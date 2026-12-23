[English](README.md) | [Українська](README.uk.md) | [Español](README.es.md) | [Français](README.fr.md)

# calamares-sunshine

[Calamares](https://calamares.io) 3.4.2 con los parches y módulos de [Sunshine OS](https://github.com/tak0dan/SunshineOS).
Sustituye a `calamares` (`provides=calamares`, `conflicts=calamares`), así que instálalo solo cuando quieras estos cambios.

Parches (`patches/`): la leyenda de particiones usa el color de texto del tema, la página de swap recibe el tamaño de la partición raíz, el cuadro de sistema de archivos de «borrar disco» muestra el valor predeterminado real, las páginas se desplazan y la ventana nunca crece más que la pantalla (el botón Instalar sigue accesible en pantallas pequeñas), y los botones de elección de particiones reservan su espacio de diseño solo después de que los botones existan. El último cambio evita un fallo por puntero nulo durante el arranque del módulo de particiones.
Módulos (`modules/`): `sunshinestars` (selector del mapa estelar), `sunshineappsview` (paquetes de software según Sun/Moon), `sunshinedbpass` y `sunshineswap`; la página de actualización viene de `sunshine-upgrade`. Después de Usuarios, el flujo ofrece Starmap, un escritorio principal obligatorio, escritorios/gestores de ventanas adicionales opcionales y luego el software. Starmap lee el archivo aparte `install-methods.json` instalado por `sunshine-starmap`; el control deslizante Stable/Beta/Alpha/Preview filtra por madurez y el interruptor en línea filtra por las capacidades de instalación declaradas. Los valores predeterminados de escritorio y software provienen del Sun y las Moons elegidos. Las apps Nix elegidas para Eirwen se guardan para su instalador Nix y nunca se envían a operaciones de paquetes de Arch.

Calamares es GPL-3.0-or-later; estos archivos también. Las etiquetas de versión tienen la forma `v3.4.2-14` (versión del upstream, release del paquete).
AUR: `calamares-sunshine`.

La prueba del filtro de Starmap ejecuta la página Qt real fuera de pantalla y comprueba que cambiar la estabilidad o el modo de instalación conserva las marcas de Moon y de opciones, y deshabilita Siguiente para un Sun filtrado. También comprueba que la falta de datos de `install-methods.json` falla de forma segura: `tests/run-starmap-filter-ui.sh`.
