# Quantik

> Caml Light · Programación funcional

**Propósito:** Juego Quantik por turnos con persistencia en archivos de texto.

## Funcionamiento general

Crear partida → cargar tablero → validar jugada → guardar respaldo → actualizar tablero → comprobar final.

## Conocimientos aplicados

Recursividad, tuplas, patrones, validación de reglas y selección heurística.

## Ejemplo de uso

Crear partida y colocar cubo blanco en A0; solicitar después una jugada automática.

## Descripción y alcance del proyecto

Este proyecto lo realicé en el curso de Lenguajes de Programación del TEC en 2026. La idea era crear una versión de Quantik en Caml Light, donde se pueda jugar de forma manual o dejar que el programa realice una jugada.

El tablero es de 4x4 y se guarda en un archivo de texto para poder continuar la partida en otra ejecución. El programa revisa el turno, las piezas disponibles, las posiciones y las reglas del juego, además de indicar cuándo hay un ganador o un empate.

## Cómo utilizarlo

Se ocupa Caml Light (no OCaml). Desde el intérprete, ubicado en la carpeta del repositorio, cargar el archivo con:

```text
load "src/Quantik.ml";;
CreaPartida ();;
JuegaPersona `B` `C` (`A`,0);;
JuegaQuantik ();;
MostrarTablero ();;
```

Para más información está el [manual de uso](docs/MANUAL.md).

## Sobre esta versión

Se conserva la implementación académica original con ajustes de asistencia de IA para validar el formato de las partidas, impedir jugadas después de completar una línea ganadora y priorizar victorias inmediatas en el jugador automático. La estrategia alternativa sigue siendo escoger la primera jugada válida.

La revisión fue estática: todavía se ocupa comprobar la carga y las pruebas en Caml Light. No se ha verificado la ejecución en este entorno.

## Documentación complementaria

- [Manual de usuario](docs/MANUAL.md)
- [Documentación técnica](docs/DOCUMENTACION_TECNICA.md)
- [Pruebas y limitaciones](docs/PRUEBAS.md)

**Estado de verificación:** Revisión estática; intérprete Caml Light no disponible para pruebas.
