# Manual de uso

## Iniciar

Abrir Caml Light en la carpeta del repositorio y ejecutar `load "src/Quantik.ml";;`. Crear una partida con `CreaPartida ();;`. El tablero se guarda en `Quantik.TXT` en el directorio actual.

## Reglas

El tablero tiene cuatro columnas (A–D) y cuatro filas (0–3). Cada jugador dispone de dos piezas de cada tipo: C (cubo), D (cilindro), E (esfera) y V (cono). Empiezan las blancas (B), seguidas por las negras (N). No se puede ocupar una casilla usada ni colocar una pieza del mismo tipo que una del rival en la misma fila, columna o región de 2x2. Se gana completando cuatro formas distintas en una de esas líneas o regiones, o dejando al rival sin jugadas válidas. El programa también contempla el empate.

## Funciones

| Función | Uso |
|---|---|
| `CreaPartida ();;` | Crea una partida vacía. |
| ``JuegaPersona `B` `C` (`A`,0);;`` | Coloca un cubo blanco en A0. |
| `JuegaQuantik ();;` | El programa juega el turno actual. |
| `MostrarTablero ();;` | Muestra las cuatro filas. |

Los caracteres se escriben entre acentos graves, según la sintaxis de Caml Light. Ejemplo de partida:

```text
CreaPartida ();;
JuegaPersona `B` `C` (`A`,0);;
JuegaPersona `N` `V` (`C`,3);;
JuegaQuantik ();;
MostrarTablero ();;
```

## Archivos

`Quantik.TXT` contiene cuatro líneas de cuatro caracteres: puntos para casillas vacías, mayúsculas para blancas y minúsculas para negras. `Quantik.BKP` conserva el estado anterior cuando se guarda una jugada. Una jugada inválida no debería modificar el tablero.

## Comprobaciones pendientes

En Caml Light, comprobar creación, alternancia de turnos, coordenadas inválidas, casillas ocupadas, límites de piezas, restricciones del rival, archivo incompleto o con caracteres inválidos, victoria, empate, bloqueo de jugadas después de ganar y respaldo. Los comandos anteriores corresponden al código revisado, pero no se han ejecutado aquí.

## Ejemplo de comprobación

Crear partida y colocar cubo blanco en A0; solicitar después una jugada automática.

Para requisitos y comandos de ejecución consulte el [README](../README.md). Para conocer los límites de las pruebas consulte [Pruebas](PRUEBAS.md).
