# TECNOELECTRIC — Empaquetado para Aplicación Android (APK)

Este paquete contiene todo lo necesario para convertir tu simulador HTML en una aplicación **APK nativa de Android** mediante tres rutas posibles:

## Opción 1: Compilación Local con Capacitor + Android Studio (Recomendada)
1. Instala **Node.js (v18+)** y **Android Studio**.
2. Abre una terminal dentro de esta carpeta (o ejecuta `generar_android.bat` en Windows) y corre:
   ```bash
   npm install
   npx cap add android
   npx cap sync android
   npx cap open android
   ```
3. En Android Studio, ve al menú superior: **Build > Build Bundle(s) / APK(s) > Build APK(s)**.
4. El archivo `app-debug.apk` quedará listo para instalar en cualquier teléfono o tablet Android.

## Opción 2: Compilación Automática en la Nube con GitHub Actions (Sin instalar nada)
1. Sube el contenido de este ZIP a un repositorio en **GitHub**.
2. Ve a la pestaña **Actions** y ejecuta el flujo **Compilar APK Android (TECNOELECTRIC)**.
3. Al finalizar (~3 minutos), descarga el artefacto `TECNOELECTRIC-NOM001-debug.apk` directamente desde la página del workflow.

## Opción 3: Empaquetadores Web-to-APK / Cordova
- Este ZIP incluye `config.xml` (compatible con **Apache Cordova / VoltBuilder**) y `www/manifest.json` + `www/sw.js` (compatible con **PWABuilder** o **WebIntoApp**).
- Simplemente sube este archivo `.zip` directamente a VoltBuilder o selecciona `www/index.html` en tu herramienta preferida.

> **Nota sobre modo sin conexión (Offline):** El archivo `www/index.html` carga Tailwind CSS y Google Fonts desde CDN. Si deseas que la app funcione 100% sin internet, descarga `tailwindcss` localmente en `www/` y enlázalo en lugar del script CDN.
