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
  <title>Crear cuenta</title>
</head>

<body class="auth-screen min-h-screen flex items-center justify-center">
  <div class="relative w-80 group">
    <span class="pointer-events-none absolute inset-0 rounded-2xl bg-cardback"></span>

    <div class="relative bg-card border border-gray-400 rounded-2xl p-5 flex flex-col gap-4 shadow-md transition-all duration-150 ease-out">
      <h1 class="text-lg font-semibold text-center">Crear cuenta</h1>

      <#if message?has_content>
        <div class="text-sm text-red-500 bg-red-100 p-2 rounded">${message.summary}</div>
      </#if>

      <form id="kc-register-form" action="${url.registrationAction}" method="post" class="flex flex-col gap-3">

        <!-- Usuario -->
        <div class="relative group">
          <span class="absolute inset-0 rounded-md bg-cardback"></span>
          <span class="absolute inset-0 rounded-md translate-x-1 translate-y-1 bg-[--color-border] transition-all duration-150 ease-out"></span>
          <input type="text" name="username" placeholder="Usuario" required class="relative w-full bg-card border border-[--color-border] rounded-md px-3 py-2 text-sm input-3d" />
        </div>

        <!-- Contraseña -->
        <div class="relative group">
          <span class="absolute inset-0 rounded-md bg-cardback"></span>
          <span class="absolute inset-0 rounded-md translate-x-1 translate-y-1 bg-[--color-border] transition-all duration-150 ease-out"></span>
          <input type="password" name="password" placeholder="Contraseña (mín 8 caracteres)" required class="relative w-full bg-card border border-[--color-border] rounded-md px-3 py-2 text-sm input-3d" />
        </div>

        <!-- Confirmar Contraseña -->
        <div class="relative group">
          <span class="absolute inset-0 rounded-md bg-cardback"></span>
          <span class="absolute inset-0 rounded-md translate-x-1 translate-y-1 bg-[--color-border] transition-all duration-150 ease-out"></span>
          <input type="password" name="password-confirm" placeholder="Confirmar contraseña" required class="relative w-full bg-card border border-[--color-border] rounded-md px-3 py-2 text-sm input-3d" />
        </div>

        <!-- Botón -->
        <div class="relative inline-block self-end mt-2">
          <span class="absolute inset-0 rounded-lg bg-green-900 translate-x-1 translate-y-1 transition-all duration-150 ease-out"></span>
          <button type="submit" class="relative px-4 py-2 rounded-lg bg-green-500 text-sm font-medium transition-all duration-150 ease-out hover:-translate-x-1 hover:-translate-y-1 hover:bg-green-400 active:translate-x-1 active:translate-y-1">
            Crear cuenta
          </button>
        </div>

      </form>

      <!-- Enlace al login -->
      <div class="text-center text-sm text-gray-600 mt-2">
        ¿Ya tienes cuenta? 
        <a href="${url.loginUrl}" class="text-green-500 hover:text-green-400 font-medium transition-colors">
          Iniciar sesión
        </a>
      </div>
    </div>
  </div>
</body>
</html>