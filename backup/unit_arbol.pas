unit Unit_arbol;

INTERFACE
USES CRT, Unit_archivo_propietarios, Unit_archivo_terreno, otros_procedimientos,disenio,SysUtils ;
TYPE
  T_DATO_ARBOL=RECORD
    POS:BYTE;
    CLAVE:STRING[200];
  end;
  T_PUNT=^T_NODO;
  T_NODO=RECORD
    INFO:T_DATO_ARBOL;
    SAD,SAI:T_PUNT;
  end;


PROCEDURE CREAR_ARBOL (VAR RAIZ:T_PUNT);
PROCEDURE AGREGAR_PROPIETARIO (VAR ARCH:T_ARCHIVO_PROPIETARIOS; VAR R_APYNOM,R_DNI:T_PUNT);
PROCEDURE AGREGAR_TERRENO (VAR ARCH:T_ARCHIVO_TERRENOS; VAR R_NPM,R_FECHA:T_PUNT);
PROCEDURE AGREGAR_ARBOL (VAR RAIZ:T_PUNT; X:T_DATO_ARBOL);
FUNCTION ARBOL_VACIO (RAIZ:T_PUNT): BOOLEAN;
FUNCTION ARBOL_LLENO (RAIZ:T_PUNT): BOOLEAN;
PROCEDURE INORDEN (VAR RAIZ: T_PUNT;VAR ARCH: T_ARCHIVO_PROPIETARIOS) ;
FUNCTION PREORDEN( RAIZ:T_PUNT;BUSCADO:STRING):T_PUNT;

implementation
PROCEDURE CREAR_ARBOL (VAR RAIZ:T_PUNT);
BEGIN
    RAIZ:= NIL;
  END;
PROCEDURE AGREGAR_PROPIETARIO (VAR ARCH:T_ARCHIVO_PROPIETARIOS; VAR R_APYNOM,R_DNI:T_PUNT);
VAR
  X:T_DATO2;
  Z,Y:T_DATO_ARBOL;
BEGIN
WHILE NOT EOF(ARCH) DO
        BEGIN
        READ(ARCH,X);
          y.CLAVE:= x.dni;
          y.pos:= filepos(arch)-1;
          z.CLAVE:= concat(x.apellido,' ',x.nombre);
          z.pos:=filepos(arch)-1;
          AGREGAR_ARBOL (R_DNI,y);
          AGREGAR_ARBOL (R_APYNOM,z);
        end;
END;
PROCEDURE AGREGAR_TERRENO (VAR ARCH:T_ARCHIVO_TERRENOS;VAR R_NPM,R_FECHA:T_PUNT);
VAR
  X:T_DATO1;
  Z,Y:T_DATO_ARBOL;
BEGIN
WHILE NOT EOF(ARCH) DO
        BEGIN
        READ(ARCH,X);
          y.CLAVE:= Inttostr(x.Numero_de_contribuyente);
          y.pos:= filepos(arch)-1;
          z.CLAVE:=x.fecha_inscripcion;
          z.pos:=filepos(arch)-1;
          AGREGAR_ARBOL (R_NPM,y);
          AGREGAR_ARBOL (R_FECHA,z);
        end;
END;
PROCEDURE AGREGAR_ARBOL (VAR RAIZ:T_PUNT; X:T_DATO_ARBOL);
  BEGIN
        IF RAIZ = NIL THEN
                            BEGIN
                            NEW (RAIZ);
                            RAIZ^.INFO.CLAVE:= X.CLAVE;
                            RAIZ^.INFO.POS:= X.POS;
                            RAIZ^.SAI:= NIL;
                            RAIZ^.SAD:= NIL;
                            END
                    ELSE   IF RAIZ^.INFO.CLAVE > X.CLAVE THEN AGREGAR_ARBOL (RAIZ^.SAI,X)
                                             ELSE AGREGAR_ARBOL (RAIZ^.SAD,X)

   END;
FUNCTION ARBOL_VACIO (RAIZ:T_PUNT): BOOLEAN;
   BEGIN
        ARBOL_VACIO:= RAIZ  = NIL;
   END;
FUNCTION ARBOL_LLENO (RAIZ:T_PUNT): BOOLEAN;
    BEGIN
         ARBOL_LLENO:= GETHEAPSTATUS.TOTALFREE < SIZEOF (T_NODO);
    END;
FUNCTION PREORDEN(RAIZ:T_PUNT;BUSCADO:STRING):T_PUNT;
   BEGIN
        IF (RAIZ =  NIL) THEN  PREORDEN := NIL
   ELSE
        IF ( RAIZ^.INFO.CLAVE  = BUSCADO) THEN
                 PREORDEN:= RAIZ
   ELSE IF RAIZ^.INFO.CLAVE > BUSCADO THEN
                 PREORDEN := PREORDEN(RAIZ^.SAI,BUSCADO)
   ELSE
                 PREORDEN := PREORDEN(RAIZ^.SAD,BUSCADO)

END;
PROCEDURE MUESTRAPERSONA(X:T_DATO2);
VAR
  ARCH:T_ARCHIVO_TERRENOS ;
  Y:T_DATO1;
  X1,X2,Y1,Y2:BYTE;
BEGIN
    while not eof(arch) do
    begin
      read(arch,y);
      if y.Numero_de_contribuyente= x.numero_de_contribuyente then
      begin
      Window (x1, y1, x2, y2);
      CAJA (1,Y1,120,Y1, 19);
      WRITELN(X.APELLIDO,' ',X.NOMBRE);
      WRITELN('Avaluo: ',Y.Avaluo);
      end;
    end;
  end;
PROCEDURE MOSTRARDATOSPERSONAS (VAR RAIZ: T_PUNT;VAR ARCH: T_ARCHIVO_PROPIETARIOS;BUSCADO:STRING);
var
  A:T_DATO_ARBOL;
  X:T_DATO2;
begin
  WHILE NOT EOF(ARCH) DO
       BEGIN
       READ(ARCH,X);
        IF CONCAT(X.APELLIDO,' ',X.NOMBRE)=BUSCADO THEN
        MUESTRAPERSONA(X);
        end;
end;
PROCEDURE INORDEN (VAR RAIZ: T_PUNT;VAR ARCH: T_ARCHIVO_PROPIETARIOS) ;
VAR
  A:T_DATO_ARBOL;
BEGIN
  IF (RAIZ <> NIL) THEN
     BEGIN
       INORDEN(RAIZ^.SAI,ARCH);
       A:=RAIZ^.INFO;
       MOSTRARDATOSPERSONAS(RAIZ,ARCH,A.CLAVE);
       INORDEN(RAIZ^.SAD,ARCH);
       end ;
  end;


 END.

