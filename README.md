# CENTRIX
**Centrix** es una colección de scripts de **Bash** desarrollados para personalizar y configurar el entorno de escritorio **Xfce** en sistemas **Slackware GNU/Linux**. El proyecto permite automatizar la instalación, limpieza y configuración de programas conforme a las preferencias y criterios definidos por su desarrollador, facilitando así la preparación de un entorno de escritorio personalizado.
El instalador ofrece flexibilidad permitiendo instalar programas varios seleccionados por el desarrollador.

![Desktop Centrix](DESIGN/desktop.png)

### INSPIRACIÓN
La creación del proyecto **Centrix** surge en base a proyectos de la misma indole, proyectos personales donde los/as respectivos/as creadores/as brindan un sistema operativo con base GNU/Linux a la comunidad en base a sus preferencias y como ellos ven el sistema operativo ideal (Sin animos de ofender).

**Centrix** ofrece de misma forma una visión del creador de como deberian ser los sistemas GNU/Linux (Al menos a nivel de personalización).

### REQUISITOS
- Un sistema Slackware GNU/Linux 15.0 instalado con el entorno de escritorio **Xfce** predeterminado.
- El programa Git instalado, para poder clonar el repositorio desde la plataforma **GitHub**.
- Conexión a Internet para descargar paquetes.
- Un equipo con arquitectura x86_64 bits.

### ADVERTENCIA
**Centrix** va a instalar y eliminar paquetes del entorno de escritorio **Xfce**, así como modificar la configuración del sistema y el archivo `.bashrc`. 
Se recomienda encarecidamente revisar los scripts del proyecto antes de ejecutarlos y asegúrate de comprender las operaciones que realizan.

### INSTALACIÓN Y USO
```
git clone https://github.com/JIRT2007/centrix.git
./centrix/install.sh
```
El instalador de **Centrix** es muy intuitivo y ofrece una limpieza e instalación de programas. De mismo modo al finalizar el instalador se brinda la opción de configurar las credenciales locales de **Git**.
El mismo repositorio del proyecto incluye un script para la instalación de Slackbuilds seleccionados como opcionales por el desarrollador del proyecto, el mismo se utiliza de la siguiente forma:
```
./.centrix/SCRIPTS/install_slackbuilds.sh
```
Y un script para actualizar los mismos Slackbuilds:
```
./.centrix/SCRIPTS/update_slackbuilds.sh
```
Los Slackbuilds que el script actualiza son los seleccionados por el proyecto.
Todo el contenido del proyecto se encuentra respaldado en `$HOME/.centrix` al realizar la primera ejecución del script de instalación.

### SELECTOR DE TEMAS:
Se brinda un script sencillo de Bash para modificar el tema del entorno Xfce.
```
./$HOME/.centrix/SCRIPTS/themes.sh
```

### KEYBINDINGS:
- Whiskermenu: `Super/Windows`
- Xfce4-Appfinder: `Alt + W` 
- Emulador de terminal: `Alt + Q`
- Cerrar ventanas: `Alt + C`
- Maximizar ventanas: `Alt + Up`
- Posicion derecha de ventanas: `Alt + Right`
- Posicion izquierda de ventanas: `Alt + Left`

### LICENCIA
**Centrix** está sujeto a las políticas de uso y distribución establecidas por la **Licencia Pública General v2.0**. Puedes consultar la documentación oficial en el sitio web del proyecto **GNU**: *https://www.gnu.org/licenses/old-licenses/gpl-2.0.html*
