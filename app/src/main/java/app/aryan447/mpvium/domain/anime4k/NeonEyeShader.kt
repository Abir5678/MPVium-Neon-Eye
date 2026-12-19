package app.aryan447.mpvium.domain.anime4k

import android.content.Context
import java.io.File

/** Installs the bundled Neon Eye GLSL shader into app-private storage for mpv. */
object NeonEyeShader {
  private const val ASSET_NAME = "shaders/Neon_Eye.glsl"
  private const val FILE_NAME = "Neon_Eye.glsl"

  fun path(context: Context): String {
    val target = File(context.filesDir, FILE_NAME)
    if (!target.exists() || target.length() == 0L) {
      context.assets.open(ASSET_NAME).use { input ->
        target.outputStream().use { output -> input.copyTo(output) }
      }
    }
    return target.absolutePath
  }

  fun combine(anime4kChain: String, neonEyePath: String, enabled: Boolean): String =
    listOf(anime4kChain, if (enabled) neonEyePath else "")
      .filter { it.isNotBlank() }
      .joinToString(":")
}
