"""Capture and check the built portal at http://127.0.0.1:3000."""

import os
from pathlib import Path
from urllib.parse import urlsplit

from playwright.sync_api import sync_playwright

OUTPUT = Path(os.environ.get('PORTAL_CAPTURE_DIR', Path(__file__).resolve().parents[1] / 'docs' / 'screenshots'))
OUTPUT.mkdir(parents=True, exist_ok=True)
URL = os.environ.get('PORTAL_VERIFICATION_URL', 'http://127.0.0.1:3000')
TABS = {
    'en': dict(home='Home', services='Services', technologies='Technologies', projects='Projects', profile='Profile'),
    'ar': dict(home='الرئيسية', services='الخدمات', technologies='التقنيات', projects='المشاريع', profile='الملف الشخصي'),
}
errors = []
remote = []


def activate_semantics(page):
    placeholder = page.locator('flt-semantics-placeholder')
    if placeholder.count():
        # This accessibility affordance is visually hidden until keyboard focus.
        placeholder.focus()
        page.keyboard.press('Enter')
        if placeholder.count():
            placeholder.click(force=True)
    page.wait_for_selector('flt-semantics', timeout=15000, state='attached')


def capture(page, filename):
    page.wait_for_load_state('networkidle')
    page.wait_for_timeout(1600)
    page.screenshot(path=OUTPUT / filename)


def tab(page, label):
    target = page.get_by_role('button', name=label, exact=True)
    target.wait_for(timeout=10000)
    target.click()
    page.wait_for_timeout(500)


with sync_playwright() as p:
    browser = p.chromium.launch(executable_path='/usr/bin/chromium', args=['--no-sandbox'])
    def local_only(route):
        if urlsplit(route.request.url).hostname not in (urlsplit(URL).hostname, None):
            remote.append(route.request.url)
            route.abort()
        else:
            route.continue_()

    for language, locale in [('en', 'en-US'), ('ar', 'ar')]:
        context = browser.new_context(
            viewport={'width': 390, 'height': 700},
            device_scale_factor=1,
            locale=locale,
            is_mobile=True,
            has_touch=True,
        )
        context.route('**/*', local_only)
        page = context.new_page()
        page.on('pageerror', lambda error: errors.append(str(error)))
        page.on('console', lambda message: errors.append(message.text) if message.type == 'error' else None)
        page.goto(URL, wait_until='domcontentloaded', timeout=90000)
        page.wait_for_selector('flt-glass-pane', state='attached', timeout=60000)
        activate_semantics(page)
        for key, label in TABS[language].items():
            tab(page, label)
            capture(page, f'{key}-{language}.png')
        for width, height in [(320, 844), (430, 844), (844, 390), (1200, 900)]:
            page.set_viewport_size({'width': width, 'height': height})
            for label in TABS[language].values():
                tab(page, label)
            print(f'Chromium {language} {width}×{height}: all five tabs')
        context.close()
    assert not errors, errors
    assert not remote, remote
    print('Ten screenshots saved. No browser errors or external asset requests.')
