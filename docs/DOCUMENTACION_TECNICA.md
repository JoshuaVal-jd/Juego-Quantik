# Documentación técnica — Quantik

## Propósito y alcance

Juego Quantik por turnos con persistencia en archivos de texto.

## Arquitectura y organización

Guardar y Cargar manejan Quantik.TXT; Backup crea Quantik.BKP; RevisarJugada comprueba restricciones; HayGanador y TieneJugada evalúan el estado; JuegaPersona y JuegaQuantik coordinan movimientos.

## Flujo de ejecución

Crear partida → cargar tablero → validar jugada → guardar respaldo → actualizar tablero → comprobar final.

## Conceptos aplicados

Recursividad, tuplas, patrones, validación de reglas y selección heurística.

## Ejemplo para revisar el comportamiento

Crear partida y colocar cubo blanco en A0; solicitar después una jugada automática.

## Límites y verificación

Revisión estática; intérprete Caml Light no disponible para pruebas.

Para ejecutar el proyecto consulte el [manual](MANUAL.md) y el [README](../README.md).
