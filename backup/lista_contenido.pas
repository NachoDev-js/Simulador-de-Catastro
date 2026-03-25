unit lista_contenido;
{$codepage utf8}
interface  
USES
Unit_archivo_terreno,unit_archivo_propietarios,CRT,SysUtils,UNIT_ARBOL,disenio;

type
   t_punt_ter = ^t_nodo_ter;
    t_nodo_ter = record
      info:T_DATO1;
      sig:t_punt_ter;
      end;
    T_LISTA_TER = record
      tam:byte;
      cab:t_punt_ter;
      act:t_punt_ter;
      end;

   t_punt_prop = ^t_nodo_prop;

   t_nodo_prop= record
                info:t_dato2;
                sig:t_punt_prop;
                end;
    T_LISTA_PROP = record
      tam:byte;
      cab:t_punt_prop ;
      act:t_punt_prop ;
      end;

procedure LISTADO_APYNOM (var PROP:T_ARCHIVO_PROPIETARIOS;var TER:T_ARCHIVO_TERRENOS; VAR R_AYN,R_DNI:T_PUNT );
procedure listado_zona (var arch:t_archivo_terrenos;VAR ARCHP:T_ARCHIVO_PROPIETARIOS);
procedure listado_fecha (var arch:t_archivo_terrenos;VAR ARCHP:T_ARCHIVO_PROPIETARIOS);

implementation

PROCEDURE CREARLISTA_TER (VAR L:T_LISTA_TER);
BEGIN
L.TAM:=0;
L.CAB:=NIL;
END;
PROCEDURE CREAR_LISTA_PROP(VAR L:T_LISTA_PROP);
BEGIN
L.TAM:=0;
L.CAB:=NIL;
END;


PROCEDURE AGREGAR_PERSONA (VAR L_PROP:T_LISTA_PROP; X:T_DATO2);
VAR
  DIR, ANT, ACT:T_PUNT_PROP;
  APYNOM1,APYNOM2:STRING;
  apellido,nombre:string;
  repetido: Boolean;
BEGIN
  NEW (DIR);
  DIR^.INFO:= X;
  repetido := False;

  IF L_PROP.CAB<>NIL THEN
  BEGIN
    apellido:=L_PROP.CAB^.INFO.APELLIDO;
    nombre:= L_PROP.CAB^.INFO.NOMBRE;
    APYNOM1:=CONCAT(APELLIDO,' ',NOMBRE);
    APYNOM2:=CONCAT(X.apellido,' ', X.NOMBRE);
  END;

  ACT := L_PROP.CAB;
  WHILE (ACT <> NIL) AND (NOT repetido) DO
  BEGIN
    IF (ACT^.INFO.apellido = X.apellido) AND (ACT^.INFO.nombre = X.nombre) THEN
      repetido := True;
    ACT := ACT^.SIG;
  END;

  IF NOT repetido THEN
  BEGIN
    IF (L_PROP.CAB = NIL) OR (APYNOM1 > APYNOM2) THEN
    BEGIN
      DIR^.SIG:= L_PROP.CAB;
      L_PROP.CAB:=DIR;
    END
    ELSE
    BEGIN
      ANT:= L_PROP.CAB;
      L_PROP.ACT:= L_PROP.CAB^.SIG;
      WHILE (L_PROP.ACT <> NIL) AND (APYNOM1 < APYNOM2) DO
      BEGIN
        ANT:= L_PROP.ACT;
        L_PROP.ACT:= L_PROP.ACT^.SIG;
      END;
      DIR^.SIG:= L_PROP.ACT;
      ANT^.SIG:= DIR;
    END;
    L_PROP.TAM := L_PROP.TAM + 1;
  END;
END;

PROCEDURE AGREGAR_FECHA (VAR L:T_LISTA_TER; X:T_DATO1);
VAR DIR, ANT:T_PUNT_TER;
BEGIN
NEW (DIR);
DIR^.INFO:= X;
IF (L.CAB= NIL) OR (L.CAB^.INFO.FECHA_INSCRIPCION > X.FECHA_INSCRIPCION) THEN
   BEGIN
   DIR^.SIG:= L.CAB;
   L.CAB:=DIR;
   END
ELSE
    BEGIN
    ANT:= L.CAB;
    L.ACT:= L.CAB^.SIG;
    WHILE (L.ACT <> NIL) AND (L.ACT^.INFO.FECHA_INSCRIPCION < X.FECHA_INSCRIPCION) DO
          BEGIN
          ANT:= L.ACT;
          L.ACT:= L.ACT^.SIG
          END;
    DIR^.SIG:= L.ACT;
    ANT^.SIG:= DIR;
    END;
L.TAM:=L.TAM+1;
END;

PROCEDURE AGREGAR_ZONA (VAR L:T_LISTA_TER; X:T_DATO1);
VAR
   DIR, ANT:T_PUNT_TER;
BEGIN
NEW (DIR);
DIR^.INFO:= X;
IF (L.CAB= NIL) OR (L.CAB^.INFO.ZONA > X.ZONA) THEN
   BEGIN
   DIR^.SIG:= L.CAB;
   L.CAB:=DIR;
   END
ELSE
    BEGIN
    ANT:= L.CAB;
    L.ACT:= L.CAB^.SIG;
    WHILE (L.ACT <> NIL) AND (L.ACT^.INFO.ZONA < X.ZONA) DO
          BEGIN
          ANT:= L.ACT;
          L.ACT:= L.ACT^.SIG
          END;
    DIR^.SIG:= L.ACT;
    ANT^.SIG:= DIR;
    END;
L.TAM:=L.TAM+1;
END;

PROCEDURE AGREGAR (VAR L:T_LISTA_TER; X:T_DATO1);
VAR
   DIR, ANT : T_PUNT_TER;
BEGIN
NEW (DIR);
DIR^.INFO:= X;
IF (L.CAB = NIL) THEN
BEGIN
DIR^.SIG:= L.CAB;
L.CAB:=DIR;
END
ELSE
BEGIN
ANT:= L.CAB;
L.ACT:= L.CAB^.SIG;
  WHILE L.ACT <> NIL DO
  BEGIN
  ANT:= L.ACT;
  L.ACT := L.ACT^.SIG;
  end;
DIR^.SIG:= L.ACT;
ANT^.SIG:= DIR;
END;
INC(L.TAM);
END;

PROCEDURE SIGUIENTE(var L:T_LISTA_TER);
BEGIN
L.ACT:= L.ACT^.SIG;
END;
PROCEDURE SIGUIENTE_PROP(var L:T_LISTA_PROP);
BEGIN
L.ACT:= L.ACT^.SIG;
END;

PROCEDURE PRIMERO (var L:T_LISTA_TER);
BEGIN
L.ACT:= L.CAB;
END;

PROCEDURE PRIMERO_PROP (var L:T_LISTA_PROP);
BEGIN
L.ACT:= L.CAB;
END;

FUNCTION FIN (L:T_LISTA_TER): BOOLEAN;
BEGIN
FIN:=L.ACT = NIL;
END;
FUNCTION FIN_PROP (L:T_LISTA_PROP): BOOLEAN;
BEGIN
FIN_PROP:=L.ACT = NIL;
END;
PROCEDURE RECUPERAR (VAR L:T_LISTA_TER; VAR E:T_DATO1);
BEGIN
E:= L.ACT^.INFO;
END;
PROCEDURE RECUPERAR_PROP (var L:T_LISTA_PROP; VAR E:T_DATO2);
BEGIN
E:= L.ACT^.INFO;
END;

FUNCTION LISTA_VACIA (VAR L:T_LISTA_TER): BOOLEAN;
BEGIN
LISTA_VACIA:= L.TAM=0;
END;

PROCEDURE BUSQUEDA_PROPIETARIO (VAR POS:T_PUNT;VAR X:T_DATO2;VAR R_AYN:T_PUNT);
var
APYNOM:string;
BEGIN
  //CAJA (20, 1, 67, 25, 13);
  POS:=NIL;
  GOTOXY (22,3);
  WRITELN('Apellido: ');
  GOTOXY (32,3);
  READLN(X.APELLIDO);
  GOTOXY (22,4);
  WRITELN('Nombre: ');
  GOTOXY (30,4);
  READLN(X.NOMBRE);
  APYNOM:=concat(X.APELLIDO,' ',X.NOMBRE);
  POS :=PREORDEN(R_AYN, APYNOM);
END;

PROCEDURE LISTADO_APYNOM (VAR PROP:T_ARCHIVO_PROPIETARIOS;var TER:T_ARCHIVO_TERRENOS; VAR R_AYN,R_DNI:T_PUNT );
VAR
   X: t_dato2;
   Y: t_dato1;
   POS:T_PUNT;
   L:T_LISTA_PROP;
BEGIN

CREAR_LISTA_PROP(L);
SEEK(PROP,0);
WHILE NOT (EOF(PROP)) DO
BEGIN
READ(PROP,X);
IF X.ESTADO = TRUE THEN
AGREGAR_PERSONA(L,X);
END;
PRIMERO_PROP(L);
SEEK(TER,0);
WRITELN('| APELLIDO | NOMBRE | NUMERO DE CONTRIBUYENTE |');
WHILE NOT(FIN_PROP(L)) DO
BEGIN
WRITELN('');
RECUPERAR_PROP(L,X);
WRITELN('| ',X.APELLIDO ,' | ', X.NOMBRE, ' | ', X.Numero_de_contribuyente ,' | ');
SEEK(TER,0);
WRITELN('| NROº | NROº PLANO DE MESURA | VALOR | SUPERFICIE | Direccion | FECHA DE INCRIPCION | CATEGORIA | ZONA |');
WHILE NOT(EOF(TER)) DO
BEGIN
READ(TER,Y);
IF X.Numero_de_contribuyente = Y.NUMERO_DE_CONTRIBUYENTE THEN
WRITELN('| ',Y.NUMERO_DE_CONTRIBUYENTE,' | ',Y.NUMERO_DE_MENSURA :6,' | $',Y.AVALUO,' |  ',Y.SUPERFICIE,'m2 | ',Y.DOMICILIO_PARCELARIO,' | ',Y.FECHA_INSCRIPCION,' | ',Y.TIPO,' |',Y.ZONA);
END;

SIGUIENTE_PROP(L);
readkey;
END;
READKEY;
END;

FUNCTION BUSQUEDA (NUM_CONTRIBUYENTE:STRING; VAR ARCH:T_ARCHIVO_PROPIETARIOS):T_DATO2;
var
Y:T_DATO2;
BEGIN
SEEK(ARCH,0);
   WHILE NOT EOF(ARCH) DO
      BEGIN
        READ(ARCH,Y);
        IF Y.NUMERO_DE_CONTRIBUYENTE = NUM_CONTRIBUYENTE THEN
        BUSQUEDA:=Y;
      end;
END;
PROCEDURE LISTADO_ZONA ( VAR ARCH:T_ARCHIVO_TERRENOS; VAR ARCHP:T_ARCHIVO_PROPIETARIOS);
var
   x: t_dato1;
   ZONA,zona1:integer;
   NOMBRE:STRING;
begin
ZONA:=1;

WRITELN('LISTADO DE PROPIEDADES POR ZONA');

FOR ZONA:=1 TO 5 DO
BEGIN
seek (arch,0);
WRITELN('ZONA ',ZONA);
WRITELN('|         NOMBRE         | NROº | NROº PLANO |    VALOR    | SUPERFICIE |       Direccion        | CATEGORIA |');
 while (not EOF(arch)) do
   BEGIN
    READ(ARCH,X);
    zona1:= strtoint(x.zona);
    NOMBRE:=concat((BUSQUEDA(X.Numero_de_contribuyente,ARCHP)).NOMBRE,' ', (BUSQUEDA(X.Numero_de_contribuyente,ARCHP)).APELLIDO);
    IF X.ZONA=ZONA THEN
    WRITELN('| ',NOMBRE:22,' | ',X.NUMERO_DE_CONTRIBUYENTE:4,' | ',X.NUMERO_DE_MENSURA:10,' | $ ',X.AVALUO:9,' | ',X.SUPERFICIE:8,'m2 | ',X.DOMICILIO_PARCELARIO:22,' | ',X.TIPO:5,'     | ');
    end;
 readkey;

end;
clrscr;
end;


procedure listado_fecha (var arch:t_archivo_terrenos; VAR ARCHP:T_ARCHIVO_PROPIETARIOS);
var
 x: t_dato1;
 anio,NOMBRE:string;
 l:t_lista_ter;
 begin
 gotoxy (7,6);
 WRITE ('Ingrese el año a listar: ');
 readln (anio);
 clrscr;
 seek (arch,0);
 crearlista_ter(l);

 while (not eof (arch)) do
       begin
       READ(ARCH,X);
       if copy(X.FECHA_INSCRIPCION,1,4)= anio then
       agregar_fecha (L,X);
       end;
 WRITELN('LISTADO DE LAS INSCRIPCIONES EN EL AÑO ',ANIO);
 WRITELN('|       NOMBRE       | NROº PLANO |   VALOR   | SUPERFICIE |    Direccion    | FECHA DE INCRIPCION | CATEGORIA | ZONA |');
 PRIMERO(L);
 WHILE NOT(FIN (L)) DO
       BEGIN
       RECUPERAR(L,X);
       NOMBRE:=concat((BUSQUEDA(X.Numero_de_contribuyente,ARCHP)).NOMBRE,' ', (BUSQUEDA(X.Numero_de_contribuyente,ARCHP)).APELLIDO);
       WRITELN('| ',NOMBRE:18,' | ',X.NUMERO_DE_MENSURA:10,' | $ ',X.AVALUO:7,' | ',X.SUPERFICIE:8,'m2 | ',X.DOMICILIO_PARCELARIO:15,' | ',X.FECHA_INSCRIPCION:19,' | ',X.TIPO:9,' | ',X.ZONA:4, ' | ');
       SIGUIENTE(L);
       end;
 READKEY;

 clrscr;
 end;

END.
