"""Capture and check the built portal at http://127.0.0.1:3000."""

import os
import re
from pathlib import Path
from urllib.parse import urlsplit

from playwright.sync_api import sync_playwright

OUTPUT = Path(__file__).resolve().parents[1] / 'docs' / 'screenshots'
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
    page.wait_for_timeout(1100)
    page.screenshot(path=OUTPUT / filename)


def tab(page, label):
    target = page.get_by_role('button', name=label, exact=True)
    target.wait_for(timeout=10000)
    target.click()
    page.wait_for_timeout(700)


with sync_playwright() as p:
    browser = p.chromium.launch(executable_path='/usr/bin/chromium', args=['--no-sandbox'])
    context = browser.new_context(
        viewport={'width': 390, 'height': 700},
        device_scale_factor=1,
        locale='en-US',
        is_mobile=True,
        has_touch=True,
    )

    def local_only(route):
        if urlsplit(route.request.url).hostname not in (urlsplit(URL).hostname, None):
            remote.append(route.request.url)
            route.abort()
        else:
            route.continue_()

    context.route('**/*', local_only)
    splash = context.new_page()
    splash.add_init_script('''(() => {
      const schedule = window.setTimeout.bind(window);
      window.setTimeout = (callback, time, ...args) =>
        schedule(callback, time === 3000 ? 12000 : time, ...args);
    })()''')
    splash.goto(URL, wait_until='domcontentloaded', timeout=90000)
    splash.wait_for_selector('flt-glass-pane', state='attached', timeout=60000)
    activate_semantics(splash)
    splash.wait_for_timeout(500)
    splash.screenshot(path=OUTPUT / 'splash.png')
    splash.close()

    page = context.new_page()
    page.on('pageerror', lambda error: errors.append(str(error)))
    page.on('console', lambda message: errors.append(message.text) if message.type == 'error' else None)
    page.goto(URL, wait_until='domcontentloaded', timeout=90000)
    page.wait_for_selector('flt-glass-pane', state='attached', timeout=60000)
    page.wait_for_timeout(4000)
    activate_semantics(page)
    for key, label in TABS['en'].items():
        tab(page, label)
        capture(page, f'{key}-en.png')
    language = page.get_by_role('button', name=re.compile('Language|^EN$')).first
    if language.count():
        language.click()
    else:
        page.mouse.click(355, 33)
    arabic = page.locator('flt-semantics[aria-label="العربية"]').first
    arabic.wait_for(timeout=10000)
    arabic.click()
    page.wait_for_timeout(800)
    for key, label in TABS['ar'].items():
        tab(page, label)
        capture(page, f'{key}-ar.png')

    page.reload(wait_until='domcontentloaded')
    page.wait_for_timeout(4000)
    activate_semantics(page)
    assert page.get_by_role('button', name='الرئيسية', exact=True).count() == 1
    for width in (320, 360, 390, 430):
        page.set_viewport_size({'width': width, 'height': 844})
        for label in TABS['ar'].values():
            tab(page, label)
        print(f'Chromium viewport {width}×844: all Arabic tabs')
    for label, dims in [('landscape', {'width': 844, 'height': 390}),
                        ('desktop', {'width': 1200, 'height': 900})]:
        page.set_viewport_size(dims)
        for title in TABS['ar'].values():
            tab(page, title)
        print(f'Chromium {label}: all Arabic tabs')
    assert not errors, errors
    assert not remote, remote
    print('11 screenshots saved. Arabic survives reload. No browser errors or external asset requests.')
