(* El tablero utiliza cuatro cadenas de cuatro caracteres. Las operaciones de juego validan el estado antes de modificar Quantik.TXT; Backup conserva la partida anterior. *)
(* Quantik - Joshua Valverde Arguedas, 2026. Proyecto academico. *)
(* Revision para portafolio: validacion de archivo, fin de partida y estrategia. *)

let mapa=("....","....","....","....");;

(* E=Esfera *)
(* C=Cubo *)
(* V=Cono *)
(* D=Cilindro *)
(* Mayusculas=Blancas *)
(* Minusculas=Negras *)


let Guardar partida=     (* Guarda el mapa en Quantik.TXT *)
  let (fila0,fila1,fila2,fila3)=partida in
  let archivo=open_out "Quantik.TXT" in
  output_string archivo fila0;
  output_string archivo "\n";
  output_string archivo fila1;
  output_string archivo "\n";
  output_string archivo fila2;
  output_string archivo "\n";
  output_string archivo fila3;
  close_out archivo;;


exception FormatoIncorrecto;;

let FilaValida linea=
  let rec Revisar i=
    match i with
      4->true
    | _->(match nth_char linea i with
        `.` | `C` | `D` | `E` | `V` | `c` | `d` | `e` | `v`->Revisar (i+1)
      | _->false)
  in
  match string_length linea=4 with
    true->Revisar 0 | false->false;;

let Cargar ()=     (* Lee el mapa guardado en Quantik.TXT *)
  let archivo=open_in "Quantik.TXT" in
  let partida=
    try
      let fila0=input_line archivo in
      let fila1=input_line archivo in
      let fila2=input_line archivo in
      let fila3=input_line archivo in
      let extra=(try let linea=input_line archivo in true with End_of_file->false) in
      match (FilaValida fila0) & (FilaValida fila1) & (FilaValida fila2) & (FilaValida fila3) & (not extra) with
        true->(fila0,fila1,fila2,fila3)
      | false->raise FormatoIncorrecto
    with e->close_in archivo; raise e
  in
  close_in archivo;
  partida;;


let MostrarTablero ()=     (* Muestra el tablero ordenado *)
  let (fila0,fila1,fila2,fila3)=Cargar () in
  print_string (fila0^"\n"^fila1^"\n"^fila2^"\n"^fila3^"\n");;


let Backup ()=     (* Crea una copia del archivo Quantik.TXT *)
  let rec CopiarArchivo origen copia=
    try
      let caracter=input_char origen in
      output_char copia caracter;
      CopiarArchivo origen copia
    with End_of_file->()
  in
  try
    let origen=open_in "Quantik.TXT" in
    let copia=open_out "Quantik.BKP" in
    CopiarArchivo origen copia;
    close_in origen;
    close_out copia
  with sys__Sys_error _->();;


let CreaPartida ()=     (* Crea una partida nueva *)
  Backup ();
  Guardar mapa;
  "Partida creada exitosamente";;


let HayGanador partida=     (* Revisa todo el tablero para ver si hay algun ganador *)

  let FilaMapa fila=
    match fila with
      0->let (a,b,c,d)=partida in a | 1->let (a,b,c,d)=partida in b | 2->let (a,b,c,d)=partida in c | 3->let (a,b,c,d)=partida in d | _->""
  in

  let Valor fila columna=
    nth_char (FilaMapa fila) columna
  in

  let Esta pieza a b c d=
    (a=pieza) or (b=pieza) or (c=pieza) or (d=pieza)
  in

  let Completo a b c d=
    ((Esta `E` a b c d) or (Esta `e` a b c d)) & ((Esta `C` a b c d) or (Esta `c` a b c d)) & ((Esta `V` a b c d) or (Esta `v` a b c d)) & ((Esta `D` a b c d) or (Esta `d` a b c d))
  in

  (* Revisa filas *)
  (Completo (Valor 0 0) (Valor 0 1) (Valor 0 2) (Valor 0 3)) or
  (Completo (Valor 1 0) (Valor 1 1) (Valor 1 2) (Valor 1 3)) or
  (Completo (Valor 2 0) (Valor 2 1) (Valor 2 2) (Valor 2 3)) or
  (Completo (Valor 3 0) (Valor 3 1) (Valor 3 2) (Valor 3 3)) or

  (* Revisa columnas *)
  (Completo (Valor 0 0) (Valor 1 0) (Valor 2 0) (Valor 3 0)) or
  (Completo (Valor 0 1) (Valor 1 1) (Valor 2 1) (Valor 3 1)) or
  (Completo (Valor 0 2) (Valor 1 2) (Valor 2 2) (Valor 3 2)) or
  (Completo (Valor 0 3) (Valor 1 3) (Valor 2 3) (Valor 3 3)) or

  (* Revisa regiones *)
  (Completo (Valor 0 0) (Valor 0 1) (Valor 1 0) (Valor 1 1)) or
  (Completo (Valor 0 2) (Valor 0 3) (Valor 1 2) (Valor 1 3)) or
  (Completo (Valor 2 0) (Valor 2 1) (Valor 3 0) (Valor 3 1)) or
  (Completo (Valor 2 2) (Valor 2 3) (Valor 3 2) (Valor 3 3));;


let RevisarJugada partida color forma (columna,fila)=     (* Revisa que la jugada sea valida *)

  let FilaMapa numero=     (* Obtiene una fila del tablero *)
    match numero with
      0->let (a,b,c,d)=partida in a | 1->let (a,b,c,d)=partida in b | 2->let (a,b,c,d)=partida in c | 3->let (a,b,c,d)=partida in d | _->""
  in

  let Valor f c=     (* Obtiene el valor de una casilla *)
    nth_char (FilaMapa f) c
  in

  let NumeroColumna letra=     (* Convierte A B C D en 0 1 2 3 *)
    match letra with
      `A`->0 | `B`->1 | `C`->2 | `D`->3 | _->(-1)
  in

  let ColorValido c=     (* Revisa si el color ingresado es valido *)
    match c with
      `B`->true | `N`->true | _->false
  in

  let FormaValida p=     (* Revisa si la forma ingresada es valida *)
    match p with
      `C`->true | `D`->true | `E`->true | `V`->true | _->false
  in

  let CoordenadaValida letra numero=     (* Revisa si la coordenada esta dentro del tablero *)
    let c=NumeroColumna letra in
    (c>=0) & (c<=3) & (numero>=0) & (numero<=3)
  in

  let rec ContarPiezas posicion=     (* Cuenta todas las piezas que hay en el tablero *)
    match posicion with
      16->0
    | _->
        let f=posicion/4 in
        let c=posicion mod 4 in
        (match Valor f c with
          `.`->ContarPiezas (posicion+1)
        | _->1+ContarPiezas (posicion+1))
  in

  let Turno ()=     (* Calcula de quien es el turno *)
    match (ContarPiezas 0) mod 2 with
      0->`B` | _->`N`
  in

  let PiezaColor c p=     (* Convierte la pieza al color correspondiente *)
    match (c,p) with
      (`B`,_)->p | (`N`,`C`)->`c` | (`N`,`D`)->`d` | (`N`,`E`)->`e` | (`N`,`V`)->`v` | _->p
  in

  let PiezaRival c p=     (* Obtiene la misma pieza pero del color rival *)
    match (c,p) with
      (`B`,`C`)->`c` | (`B`,`D`)->`d` | (`B`,`E`)->`e` | (`B`,`V`)->`v` | (`N`,_)->p | _->p
  in

  let rec ContarPieza pieza posicion=     (* Cuenta cuantas veces aparece una pieza en el tablero *)
    match posicion with
      16->0
    | _->
        let f=posicion/4 in
        let c=posicion mod 4 in
        (match Valor f c=pieza with
          true->1+ContarPieza pieza (posicion+1)
        | false->ContarPieza pieza (posicion+1))
  in

  let HayRival c p f col=     (* Revisa si hay una pieza igual del rival en fila, columna o region *)
    let rival=PiezaRival c p in
    let iniciofila=(f/2)*2 in
    let iniciocolumna=(col/2)*2 in

    (Valor f 0=rival) or (Valor f 1=rival) or (Valor f 2=rival) or (Valor f 3=rival) or
    (Valor 0 col=rival) or (Valor 1 col=rival) or (Valor 2 col=rival) or (Valor 3 col=rival) or
    (Valor iniciofila iniciocolumna=rival) or (Valor iniciofila (iniciocolumna+1)=rival) or (Valor (iniciofila+1) iniciocolumna=rival) or (Valor (iniciofila+1) (iniciocolumna+1)=rival)
  in

  let Reemplazar linea col pieza=     (* Crea una nueva fila con la pieza colocada *)
    (sub_string linea 0 col)^(string_of_char pieza)^(sub_string linea (col+1) (3-col))
  in

  let Poner f col pieza=     (* Crea un tablero nuevo con la pieza colocada *)
    let (fila0,fila1,fila2,fila3)=partida in
    let nueva=Reemplazar (FilaMapa f) col pieza in
    match f with
      0->(nueva,fila1,fila2,fila3) | 1->(fila0,nueva,fila2,fila3) | 2->(fila0,fila1,nueva,fila3) | 3->(fila0,fila1,fila2,nueva) | _->partida
  in

  let MensajeTurno c=     (* Devuelve el mensaje si intenta jugar fuera de turno *)
    match c with
      `B`->"Las blancas no pueden jugar dos veces seguidas" | `N`->"Las negras no pueden jugar dos veces seguidas" | _->"Color incorrecto"
  in

  (* Empiezan las validaciones *)
  match (ColorValido color,FormaValida forma,CoordenadaValida columna fila,Turno ()=color) with

    (false,_,_,_)->(false,"Color incorrecto",partida)

  | (_,false,_,_)->(false,"Forma incorrecta",partida)

  | (_,_,false,_)->(false,"Casilla incorrecta",partida)

  | (_,_,_,false)->(false,MensajeTurno color,partida)

  | (true,true,true,true)->
      let numcolumna=NumeroColumna columna in

      (match Valor fila numcolumna with

        `.`->
          let pieza=PiezaColor color forma in

          (match ContarPieza pieza 0>=2 with
            true->(false,"No quedan piezas de ese tipo",partida)

          | false->
              (match HayRival color forma fila numcolumna with
                true->(false,"No se puede jugar esa pieza en esa fila, columna o region",partida)
              | false->(true,"Jugada exitosa",Poner fila numcolumna pieza)))

      | _->(false,"La casilla ya esta ocupada",partida));;

let TieneJugada partida color=     (* Revisa si el jugador tiene alguna jugada valida *)

  let Columna numero=     (* Convierte 0 1 2 3 en A B C D *)
    match numero with
      0->`A` | 1->`B` | 2->`C` | 3->`D` | _->`X`
  in

  let Forma numero=     (* Convierte 0 1 2 3 en C D E V *)
    match numero with
      0->`C` | 1->`D` | 2->`E` | 3->`V` | _->`X`
  in

  let rec Buscar intento=
    match intento with
      64->false
    | _->Probar intento

  and Probar intento=
    let posicion=intento/4 in
    let numeroforma=intento mod 4 in
    let fila=posicion/4 in
    let columna=Columna (posicion mod 4) in
    let forma=Forma numeroforma in
    let (valida,mensaje,nueva)=RevisarJugada partida color forma (columna,fila) in
    match valida with
      true->true | false->Buscar (intento+1)
  in

  Buscar 0;;

let JuegaPersona color forma coordenada=     (* Funcion principal para jugar manualmente *)

  let OtroColor c=     (* Devuelve el color contrario *)
    match c with
      `B`->`N` | `N`->`B` | _->c
  in

  let MensajeGanador c=     (* Devuelve el mensaje del ganador *)
    match c with
      `B`->"El jugador ganador es Blancas" | `N`->"El jugador ganador es Negras" | _->"Jugador incorrecto"
  in

  let rec TableroLleno partida posicion=     (* Revisa si las 16 casillas estan ocupadas *)

    let (fila0,fila1,fila2,fila3)=partida in

    let FilaMapa fila=
      match fila with
        0->fila0 | 1->fila1 | 2->fila2 | 3->fila3 | _->""
    in

    match posicion with
      16->true
    | _->
        let fila=posicion/4 in
        let columna=posicion mod 4 in
        match nth_char (FilaMapa fila) columna with
          `.`->false | _->TableroLleno partida (posicion+1)
  in

  try
    let partida=Cargar () in
    match HayGanador partida with
      true->"La partida ya termino. Cree una nueva partida"
    | false->
    let (valida,mensaje,nueva)=RevisarJugada partida color forma coordenada in

    match valida with
      false->mensaje

    | true->
        Backup ();
        Guardar nueva;

        match HayGanador nueva with
          true->MensajeGanador color

        | false->
            match TableroLleno nueva 0 with
              true->"La partida termina en empate"

            | false->
                match TieneJugada nueva (OtroColor color) with
                  false->MensajeGanador color | true->mensaje

  with
    sys__Sys_error _->"No existe una partida"
  | End_of_file->"El archivo Quantik.TXT no tiene el formato correcto"
  | FormatoIncorrecto->"El archivo Quantik.TXT no tiene el formato correcto";;


let JuegaQuantik ()=     (* Busca una victoria inmediata; si no existe, usa la primera jugada valida *)

  let Columna numero=     (* Convierte 0 1 2 3 en A B C D *)
    match numero with
      0->`A` | 1->`B` | 2->`C` | 3->`D` | _->`X`
  in

  let FilaMapa partida fila=     (* Obtiene una fila del tablero *)
    let (fila0,fila1,fila2,fila3)=partida in
    match fila with
      0->fila0 | 1->fila1 | 2->fila2 | 3->fila3 | _->""
  in

  let rec ContarPiezas partida posicion=     (* Cuenta las piezas del tablero *)
    match posicion with
      16->0
    | _->
        let fila=posicion/4 in
        let columna=posicion mod 4 in
        (match nth_char (FilaMapa partida fila) columna with
          `.`->ContarPiezas partida (posicion+1)
        | _->1+ContarPiezas partida (posicion+1))
  in

  let Turno partida=     (* Par=Blancas, Impar=Negras *)
    match (ContarPiezas partida 0) mod 2 with
      0->`B` | _->`N`
  in

  let OtroColor color=     (* Devuelve el color contrario *)
    match color with
      `B`->`N` | `N`->`B` | _->color
  in

  let NombreColor color=     (* Convierte el color a texto *)
    match color with
      `B`->"Blancas" | `N`->"Negras" | _->""
  in

  let NombrePieza forma=     (* Convierte la forma a texto *)
    match forma with
      `C`->"un cubo" | `D`->"un cilindro" | `E`->"una esfera" | `V`->"un cono" | _->"una pieza"
  in

  let rec TableroLleno partida posicion=     (* Revisa si todo el tablero esta lleno *)
    match posicion with
      16->true
    | _->
        let fila=posicion/4 in
        let columna=posicion mod 4 in
        (match nth_char (FilaMapa partida fila) columna with
          `.`->false
        | _->TableroLleno partida (posicion+1))
  in

  let rec Buscar partida color posicion formas solo_ganar=     (* Busca una jugada valida, opcionalmente ganadora *)
    match (posicion,formas) with
      (16,_)->(false,`X`,`X`,-1,partida)
    | (_,[])->Buscar partida color (posicion+1) [`C`;`D`;`E`;`V`] solo_ganar
    | (_,forma::resto)->
        let fila=posicion/4 in
        let columna=Columna (posicion mod 4) in
        let (valida,mensaje,nueva)=RevisarJugada partida color forma (columna,fila) in
        (match valida & ((not solo_ganar) or (HayGanador nueva)) with
          true->(true,forma,columna,fila,nueva)
        | false->Buscar partida color posicion resto solo_ganar)
  in

  let MensajeJugada color forma columna fila=     (* Crea el mensaje de la jugada *)
    (NombreColor color)^" juegan "^(NombrePieza forma)^" en la casilla "^(string_of_char columna)^(string_of_int fila)
  in

  try
    let partida=Cargar () in
    match HayGanador partida with
      true->"La partida ya termino. Cree una nueva partida"
    | false->
    let color=Turno partida in
    let ganadora=Buscar partida color 0 [`C`;`D`;`E`;`V`] true in
    let (existe,forma,columna,fila,nueva)=
      match ganadora with
        (true,_,_,_,_)->ganadora
      | _->Buscar partida color 0 [`C`;`D`;`E`;`V`] false
    in

    match existe with
      false->(NombreColor color)^" no tienen jugadas validas. Ganan "^(NombreColor (OtroColor color))

    | true->
        Backup ();
        Guardar nueva;

        (match HayGanador nueva with
          true->(MensajeJugada color forma columna fila)^" y ganan"

        | false->
            (match TableroLleno nueva 0 with
              true->"La partida termina en empate"

            | false->
                (match TieneJugada nueva (OtroColor color) with
                  false->(MensajeJugada color forma columna fila)^" y ganan"
                | true->MensajeJugada color forma columna fila)))

  with
    sys__Sys_error _->"No existe una partida"
  | End_of_file->"El archivo Quantik.TXT no tiene el formato correcto"
  | FormatoIncorrecto->"El archivo Quantik.TXT no tiene el formato correcto";;
