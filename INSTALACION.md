# Instalación de GroStop en Windows (lo que a mí me funcionó)

## Entorno
- Windows 11, Python 3.12 instalado de antes
- Python 3.10.11 instalado en `C:\Python310` (ruta sin espacios)
- MySQL Community Server 8.4.11 LTS

## Pasos
1. Clonar el repositorio.
2. Instalar MySQL 8.4.11 y configurarlo con MySQL Configurator.
   Contraseña de `root`: la que pide `database.yaml`.
3. Crear la base: `CREATE DATABASE online_store;`
4. Restaurar `Dump.sql` desde CMD (no funciona en PowerShell, por el símbolo `<`).
5. Crear el entorno virtual fuera del proyecto:
   `C:\Python310\python.exe -m venv C:\venvs\grostop`
6. Activarlo: `C:\venvs\grostop\Scripts\activate`
7. Instalar PyYAML 5.4.1 aparte:
   `pip install "cython<3.0" wheel`
   `pip install pyyaml==5.4.1 --no-build-isolation`
8. Instalar el resto: `pip install -r requirements.txt`
9. Ejecutar: `python run.py` y abrir http://127.0.0.1:5000

## Problemas que encontré
| Problema | Qué observé | Qué hice |
|---|---|---|
| Python 3.12 por defecto | Versiones antiguas del proyecto | Instalé Python 3.10 aparte |
| `venv` dentro del proyecto falló | `WinError 225` al arrancar `python.exe` del entorno | Lo creé en `C:\venvs\grostop` |
| PyYAML 5.4.1 no compilaba | `'build_ext' object has no attribute 'cython_sources'` | Cython menor a 3.0 y `--no-build-isolation` |

## Pendiente por entender
- `styles.css` devuelve 404 al cargar la página.
- Las contraseñas están guardadas en texto plano.

## Arranque con Docker (un solo comando)

Alternativa a la instalación manual: levanta la aplicación y la base de datos en contenedores.

**Requisitos:** Docker Desktop abierto (con el motor en marcha) y el puerto 5000 libre.

1. Desde la carpeta del proyecto (donde está `docker-compose.yml`):

   ```
   docker compose up --build
   ```

   La primera vez tarda varios minutos (descarga imágenes e instala las librerías).

2. Abre http://127.0.0.1:5000 en el navegador.
   Usuario de prueba (Cliente): `sahilgoyal@gmail.com` / `sahil@2002`.

3. Para detener, presiona Ctrl+C y ejecuta:

   ```
   docker compose down
   ```

**Notas**
- La base `online_store` se carga desde `Dump.sql` solo la primera vez. Para reiniciarla desde cero: `docker compose down -v`.
- La configuración de la base dentro de Docker está en `docker/database.yaml`. La contraseña `grostop_docker` es solo de demostración.
- Si usas la instalación manual con MySQL en Windows, detén el servidor de Flask antes de usar Docker (ambos usan el puerto 5000).