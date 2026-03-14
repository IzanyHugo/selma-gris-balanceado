# SELMA - Gris Balanceado

Tema oscuro para Windows basado en escalas de grises frios y blancos palidos, diseñado para reducir la fatiga visual y mantener un contraste suave y equilibrado durante largas sesiones frente a pantalla.

## Archivos

- selma_gris_balanceado.ps1
- restore_selma.ps1
- README.md

## Que hace

- Activa modo oscuro para sistema y aplicaciones
- Desactiva transparencias
- Aplica una paleta de grises frios equilibrada
- Ajusta bordes suaves y texto en blanco palido
- Reinicia Explorer para reflejar los cambios
- Crea copias de seguridad .reg en el Escritorio antes de modificar nada

## Ejecucion

powershell -ExecutionPolicy Bypass -File .\selma_gris_balanceado.ps1

## Restauracion

powershell -ExecutionPolicy Bypass -File .\restore_selma.ps1

## Notas

- Algunos elementos modernos de ciertas aplicaciones web pueden no obedecer totalmente a los colores del sistema.
- Si algun detalle no cambia del todo, cerrar sesion y volver a entrar suele terminar de aplicar el tema.
