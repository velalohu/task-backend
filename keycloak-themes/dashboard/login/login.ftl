<!DOCTYPE html>
<html lang="es">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <script>
      (function () {
        var duration = 12000;
        var offset = -(Date.now() % duration);

        document.documentElement.style.setProperty("--auth-grid-offset", offset + "ms");
      })();
    </script>
    <link rel="stylesheet" href="${url.resourcesPath}/css/app.css">



    <title>Login</title>
  </head>

  <body class="auth-screen min-h-screen flex items-center justify-center">
    <div class="relative w-80 group">
      <!-- borde trasero -->
      <span class="pointer-events-none absolute inset-0 rounded-2xl bg-cardback"></span>

      <!-- card -->
      <div class="relative bg-card border border-gray-400 rounded-2xl p-5 flex flex-col gap-4 shadow-md transition-all duration-150 ease-out">
        <h1 class="text-lg font-semibold text-center">Iniciar sesión</h1>

        <#if message?has_content>
          <div class="text-sm text-red-500">
            ${message.summary}
          </div>
        </#if>

        <form id="kc-form-login" action="${url.loginAction}" method="post" class="flex flex-col gap-3">
          <!-- Usuario -->
          <div class="relative group">
            <span class="absolute inset-0 rounded-md bg-cardback"></span>
            <span class="absolute inset-0 rounded-md translate-x-1 translate-y-1 bg-[--color-border] transition-all duration-150 ease-out"></span>

            <input
              type="text"
              name="username"
              placeholder="usuario"
              class="relative w-full bg-card border border-[--color-border] rounded-md px-3 py-2 text-sm input-3d"
            />
          </div>

          <!-- Contraseña -->
          <div class="relative group">
            <span class="absolute inset-0 rounded-md bg-cardback"></span>
            <span class="absolute inset-0 rounded-md translate-x-1 translate-y-1 bg-[--color-border] transition-all duration-150 ease-out"></span>

            <input
              type="password"
              name="password"
              placeholder="Contraseña"
              class="relative w-full bg-card border border-[--color-border] rounded-md px-3 py-2 text-sm input-3d"
            />
          </div>

          <!-- Botón -->
          <div class="relative inline-block self-end mt-2">
            <span class="absolute inset-0 rounded-lg bg-green-900 translate-x-1 translate-y-1 transition-all duration-150 ease-out"></span>

            <button
              type="submit"
              class="relative px-4 py-2 rounded-lg bg-green-500 text-sm font-medium transition-all duration-150 ease-out hover:-translate-x-1 hover:-translate-y-1 hover:bg-green-400 active:translate-x-1 active:translate-y-1"
            >
              Acceder
            </button>
          </div>
        </form>

        <#if realm.registrationAllowed>
          <div class="text-center text-sm text-gray-600 mt-2">
            ¿No tienes cuenta?
            <a
              href="${url.registrationUrl}"
              class="text-green-500 hover:text-green-400 font-medium transition-colors"
            >
              Crear cuenta
            </a>
          </div>
        </#if>
      </div>
    </div>
  </body>
</html>
