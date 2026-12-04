package ps.edu.alaqsa.smart_university_portal

import android.app.Activity
import android.content.Intent
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.IOException

class MainActivity : FlutterActivity() {
    private var pendingSave: Pair<ByteArray, MethodChannel.Result>? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "smart_university_portal/documents",
        ).setMethodCallHandler { call, result ->
            if (call.method != "saveCv") {
                result.notImplemented()
                return@setMethodCallHandler
            }

            val pdf = call.arguments as? ByteArray
            if (pdf == null || pdf.isEmpty() || pendingSave != null) {
                result.error("invalid_save_request", null, null)
                return@setMethodCallHandler
            }

            pendingSave = pdf to result
            val intent = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
                addCategory(Intent.CATEGORY_OPENABLE)
                type = "application/pdf"
                putExtra(Intent.EXTRA_TITLE, "CV.pdf")
            }
            try {
                startActivityForResult(intent, saveCvRequest)
            } catch (_: android.content.ActivityNotFoundException) {
                pendingSave = null
                result.error("document_picker_unavailable", null, null)
            }
        }
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != saveCvRequest) return

        val (pdf, result) = pendingSave ?: return
        pendingSave = null
        val destination = data?.data
        if (resultCode != Activity.RESULT_OK || destination == null) {
            result.success(false)
            return
        }

        try {
            val output = contentResolver.openOutputStream(destination)
                ?: throw IOException("No output stream for the selected file")
            output.use { it.write(pdf) }
            result.success(true)
        } catch (_: IOException) {
            result.error("document_write_failed", null, null)
        } catch (_: SecurityException) {
            result.error("document_permission_denied", null, null)
        }
    }

    private companion object {
        const val saveCvRequest = 0x6c90
    }
}
