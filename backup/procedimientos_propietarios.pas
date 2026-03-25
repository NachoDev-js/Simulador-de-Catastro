unit procedimientos_propietarios;
{$codepage utf8}
{$mode ObjFPC}{$H+}

interface

uses
   unit_archivo_propietarios, crt,lista_contenido,unit_arbol,procedimientos, disenio;


PROCEDURE ALTA_PROPIETARIO (VAR ARCH:T_ARCHIVO_PROPIETARIOS;VAR R_AYN,R_DNI:T_PUNT);
PROCEDURE BAJA_PROPIETARIO (VAR ARCH:T_ARCHIVO_PROPIETARIOS;VAR R_AYN,R_DNI:T_PUNT);
PROCEDURE MODIFICAR_PROPIETARIO (VAR ARCH:T_ARCHIVO_PROPIETARIOS;VAR R_AYN,R_DNI:T_PUNT);
PROCEDURE CONSULTA_PROPIETARIO (VAR ARCH:T_ARCHIVO_PROPIETARIOS;VAR R_AYN,R_DNI:T_PUNT);

implementation
  PROCEDURE GUARDAR2 (VAR  ARCH:T_ARCHIVO_PROPIETARIOS;R_AYN,R_DNI:T_PUNT; POS:T_PUNT; X:T_DATO2);
  var
    APYNOM:STRING;
  BEGIN
  APYNOM:=concat(X.apellido,' ',X.nombre);
  CARGAR_ARBOL (R_AYN,FILESIZE(ARCH)-1, APYNOM);
  CARGAR_ARBOL(R_DNI, FILESIZE(ARCH)-1, X.DNI);
  SEEK(ARCH,Filesize(arch));
  X.Estado:=TRUE;
  WRITE(ARCH,X);
  END;
PROCEDURE MODIFICAR_P (VAR X:T_DATO2);
VAR
  OP:BYTE;
BEGIN
  repeat
   TextBackground(0);
  clrscr;
  CAJA (14, 2, 80, 28, 3);
  CAJA (14, 2, 80, 5, 9);
  CAJA (14, 26, 80,29, 9);
  GOTOXY (22,3);
  WRITELN('Elija el campo a modificar');
  GOTOXY (22,6);
  TextBackground(3);
  WRITELN('1) Nombre: ',X.NOMBRE);
  GOTOXY (22,8);
  WRITELN('2) Apellido: ',X.APELLIDO);
  GOTOXY (22,10);
  WRITELN('3) Direccion: ',X.DIRECCION);
  GOTOXY (22,12);
  WRITELN('4) Ciudad: ',X.CIUDAD);
  GOTOXY (22,14);
  WRITELN('5) DNI: ',X.DNI);
  GOTOXY (22,16);
  WRITELN('6) Fecha de nacimiento (dia/mes/anio): ',X.Fecha_de_nacimiento);
  GOTOXY (22,18);
  WRITELN('7) Telefono: ',X.Telefono);
  GOTOXY (22,20);
  WRITELN('8) Email: ',X.EMAIL);
  GOTOXY (22,22);
  WRITELN('9) Numero de contribuyente: ', X.NUMERO_DE_CONTRIBUYENTE);
  GOTOXY (22,24);
  WRITELN('0) Salir');
  GOTOXY (22,27);
  TextBackground(9);
  WRITELN('Respuesta: ');
  GOTOXY (33,27);
  READLN(OP);
  CASE OP OF
  1:BEGIN
  gotoxy(22,27);
  WRITELN('Ingrese el nuevo nombre: ');
  gotoxy(47,27);
  READLN(X.NOMBRE);
  END;
  2:BEGIN
  gotoxy(22,27);
  WRITELN('Ingrese el nuevo apellido: ');
  gotoxy(49,27);
  READLN(X.APELLIDO);
  END;
  3:BEGIN
  gotoxy(22,27);
  WRITELN('Ingrese la nueva direccion: ');
  gotoxy(50,27);
  READLN(X.DIRECCION);
  END;
  4:BEGIN
  gotoxy(22,27);
  WRITELN('Ingrese la nueva ciudad: ');
  gotoxy(47,27);
  READLN(X.CIUDAD);
  END;
  5:BEGIN
  gotoxy(22,27);
  WRITELN('Ingrese el nuevo dni: ');
  gotoxy(44,27);
  READLN(X.DNI);
  WHILE COMPROBAR_DNI(X.DNI)=FALSE DO
  BEGIN
  GOTOXY (22,28);
  WRITELN('El DNI ingresado no es valido');
  GOTOXY (22,27);
  WRITELN('Ingrese el nuevo dni:               ');
  GOTOXY (44,27);
  READLN(X.DNI);
  END;
  END;
  6:BEGIN
  gotoxy(22,27);
  WRITELN('Ingrese la nueva fecha de nacimiento: ');
  gotoxy(60,27);
  READLN(X.FECHA_DE_NACIMIENTO);
  WHILE COMPROBAR_FECHA(X.FECHA_DE_NACIMIENTO)=FALSE DO
  BEGIN
  GOTOXY (22,28);
  WRITELN('La fecha ingresada no es valida');
  GOTOXY (22,27);
  WRITELN('Ingrese la nueva fecha de nacimiento:                           ');
  GOTOXY (60,27);
  READLN(X.FECHA_DE_NACIMIENTO);
  END;
  END;
  7:BEGIN
  gotoxy(22,27);
  WRITELN('Ingrese el nuevo numero de telefono: ');
  gotoxy(59,27);
  READLN(X.TELEFONO);
  END;
  8:BEGIN
  gotoxy(22,27);
  WRITELN('Ingrese el nuevo e-mail: ');
  gotoxy(47,27);
  READLN(X.EMAIL);
  END;
  9:BEGIN
  gotoxy(22,27);
  WRITELN('Ingrese el nuevo numero de contribuyente: ');
  gotoxy(64,27);
  READLN(X.NUMERO_DE_CONTRIBUYENTE);
  END;
  END;
  until OP=0;
end;

PROCEDURE BUSQUEDA_P (VAR clave:char ;VAR POS:T_PUNT;VAR X:T_DATO2;VAR R_AYN,R_DNI:T_PUNT);
var
APYNOM:string;
BEGIN
  CAJA (20, 1, 80, 30, 3);
  IF CLAVE='1' THEN
  BEGIN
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
  END
  ELSE
  IF CLAVE='2' THEN
  BEGIN
  GOTOXY (22,3);
  WRITELN('DNI: ');
  GOTOXY (27,3);
  READLN(X.DNI);
  WHILE COMPROBAR_DNI(X.DNI)=FALSE DO
  BEGIN
  GOTOXY (22,4);
  WRITELN('El DNI ingresado no es valido');
  GOTOXY (22,5);
  WRITELN('Ingrese el nuevo dni:');
  GOTOXY (44,5);
  READLN(X.DNI);
  END;
  POS :=PREORDEN(R_DNI,X.DNI);
  END ;
END;

procedure consulta(var op:char; var pos:t_punt; var x:t_dato2;VAR R_AYN,R_DNI:T_PUNT );
begin
CAJA (26, 6, 60, 20, 3);
CAJA (26, 6, 60, 9, 9);
CAJA (26, 17, 60,20, 9);
GOTOXY (28,7);
WRITELN(' BUSCAR PROPIETARIO POR ');
GOTOXY(28,11);
TextBackground(3);
WRITELN('1: APELLIDO Y NOMBRE');
GOTOXY(28,13);
WRITELN('2: DNI');
GOTOXY (28,15);
Writeln('0: REGRESAR');
GOTOXY (28,18);
TextBackground(9);
WRITE ('INGRESE OPCION:');
READLN(op);
TextBackground(0);
CLRSCR;
busqueda_p(op,pos,x,r_ayn,r_dni);
end;

PROCEDURE MOSTRAR_PROPIETARIO (X:T_DATO2);
  BEGIN
    CAJA (14, 2, 80, 28, 3);
    CAJA (14, 2, 80, 5, 9);
    CAJA (14, 26, 80,29, 9);
    TextBackground(3);
    GOTOXY (22,6);
    WRITELN('Nombre: ',X.NOMBRE);
    GOTOXY (22,8);
    WRITELN('Apellido: ',X.APELLIDO);
    GOTOXY (22,10);
    WRITELN('Direccion: ',X.DIRECCION);
    GOTOXY (22,12);
    WRITELN('Ciudad: ',X.CIUDAD);
    GOTOXY (22,14);
    WRITELN('DNI: ',X.DNI);
    GOTOXY (22,16);
    WRITELN('Fecha de nacimiento (dia/mes/anio): ',X.Fecha_de_nacimiento);
    GOTOXY (22,18);
    WRITELN('Telefono: ',X.Telefono);
    GOTOXY (22,20);
    WRITELN('Email: ',X.EMAIL);
    GOTOXY (22,22);
    WRITELN('Numero de contribuyente: ', X.NUMERO_DE_CONTRIBUYENTE);
    TextBackground(9);
  END;

PROCEDURE CARGAR_PROPIETARIO (VAR ARCH:T_ARCHIVO_PROPIETARIOS;VAR X:T_DATO2;OP:char);
  BEGIN
  IF OP='2' THEN
  BEGIN
  GOTOXY (27,3);
  WRITELN('DNI: ', X.DNI);
  GOTOXY (22,4);
  WRITELN('Apellido: ');
  GOTOXY (32,4);
  READLN(X.APELLIDO);
  GOTOXY (22,5);
  WRITELN('Nombre: ');
  GOTOXY (31,5);
  READLN(X.NOMBRE);
  END
  else
  IF OP='1' THEN
  BEGIN
  GOTOXY (22,3);
  WRITELN('Apellido: ', X.APELLIDO);
  GOTOXY (22,4);
  WRITELN('Nombre: ', X.NOMBRE);
  GOTOXY (22,5);
  WRITELN('DNI: ');
  GOTOXY (27,5);
  READLN(X.DNI);

  WHILE COMPROBAR_DNI(X.DNI)=FALSE DO
  BEGIN
  GOTOXY (22,6);
  WRITELN('El DNI ingresado no es valido');
  GOTOXY (22,7);
  WRITELN('Ingrese el nuevo dni:                                                           ');
  GOTOXY (44,7);
  READLN(X.DNI);
  GOTOXY (1,6);
  clreol;
  GOTOXY (1,7);
  clreol;
  GOTOXY (22,5);
  WRITELN('DNI: ', X.DNI);
  GOTOXY (27,5);
  END;
  END;
  GOTOXY (22,6);
  WRITEln('Direccion:                                                       ');
  GOTOXY (32,6);
  READln(X.DIRECCION);
  GOTOXY (22,7);
  WRITELN('Ciudad: ');
  GOTOXY (30,7);
  READLN(X.CIUDAD);
  GOTOXY (22,8);
  WRITELN('Fecha de nacimiento (año/mes/dia): ');
  GOTOXY (57,8);
  READLN(X.FECHA_DE_NACIMIENTO);
  WHILE COMPROBAR_FECHA(X.FECHA_DE_NACIMIENTO)=FALSE DO
  BEGIN
  GOTOXY (22,9);
  WRITELN('La fecha ingresada no es valida');
  GOTOXY (22,8);
  WRITELN('Ingrese la nueva fecha de nacimiento:                                   ');
  GOTOXY (59,8);
  READLN(X.FECHA_DE_NACIMIENTO);
  end;
  GOTOXY (1,9);
  clreol;
  GOTOXY (22,9);
  WRITELN('Telefono: ');
  GOTOXY (32,9);
  READLN(X.TELEFONO);
  GOTOXY (22,10);
  WRITELN('Email: ');
  GOTOXY (29,10);
  READLN(X.EMAIL);
  WHILE COMPROBAR_MAIL(X.EMAIL)=FALSE DO
  BEGIN
  GOTOXY (22,11);
  WRITELN('El mail ingresado no es valido');
  GOTOXY (22,10);
  WRITELN('Ingrese el nuevo mail:                           ');
  GOTOXY (44,10);
  READLN(X.EMAIL);
  end;
  GOTOXY (1,11);
  clreol;
  GOTOXY (22,11);
  WRITELN('Numero de contribuyente: ');
  GOTOXY (46,11);
  READLN(X.NUMERO_DE_CONTRIBUYENTE);
  while NOT(COMPROBAR_NUMERO_CONTRIBUYENTE(X.NUMERO_DE_CONTRIBUYENTE)) DO
  begin
  GOTOXY (1,11);
  clreol;
  GOTOXY (22,12);
  WRITELN('El numero de contribuyente no es valido');
  GOTOXY (22,11);
  WRITELN('Numero de contribuyente: ');
  GOTOXY (46,11);
  READLN(X.NUMERO_DE_CONTRIBUYENTE);
  end;
  X.ESTADO:= TRUE;
  SEEK(ARCH,FILESIZE(ARCH));
  WRITE(ARCH,X);
  clrscr;

  MOSTRAR_PROPIETARIO (X);
 { APYNOM:=concat(X.apellido,' ',X.nombre);
  CARGAR_ARBOL (R_AYN,FILESIZE(ARCH)-1, APYNOM);
  CARGAR_ARBOL(R_DNI, FILESIZE(ARCH)-1, X.DNI);}
end;
PROCEDURE ESTADO_PROPIETARIO (VAR ARCH:T_ARCHIVO_PROPIETARIOS;POS:BYTE;var X:T_DATO2);
BEGIN
  SEEK(ARCH,POS);
  Read(ARCH, X);
  TextBackground(0);
  clrscr;
  {IF X.ESTADO=TRUE THEN
  begin

  clrscr;
  CAJA (6, 6, 120, 20, 3);
  gotoxy(23,11);
  WRITELN('EL PROPIETARIO INGRESADO YA EXISTE ');
  gotoxy(23,13);
  WRITELN('Presiona ENTER para ver sus datos');
  readkey;
  TextBackground(0);
  end
  else
  begin
  clrscr;
  CAJA (0, 17, 241,5, 13);
  CAJA (0, 17, 241,16, 13);
  gotoxy(13,11);
  WRITELN('LOS DATOS DEL PROPIETARIO INGRESADO YA EXISTEN EN EL SISTEMA');
  gotoxy(23,13);
  WRITELN('Presiona ENTER para ver sus datos');
  readkey;
  end ;
  clrscr;
  TextBackground(0);}

  MOSTRAR_PROPIETARIO (X);
end;

PROCEDURE ALTA_PROPIETARIO (VAR ARCH:T_ARCHIVO_PROPIETARIOS;VAR R_AYN,R_DNI:T_PUNT);
VAR
  X:T_DATO2;
  CLAVE:char;
  POS:T_PUNT;
  RESPUESTA,RESPUESTA1,RESPUESTA2:STRING;
BEGIN
clrscr;
  POS:=NIL;
  CLAVE:='0';
  consulta(CLAVE,POS,X,R_AYN,R_DNI);
  if (clave='1') or (clave='2') then
  begin
  IF POS=NIL THEN
  BEGIN
   clrscr;
   CARGAR_PROPIETARIO(ARCH,X,CLAVE);
   GUARDAR2(ARCH,R_AYN,R_DNI,POS,X);
   clrscr;
   gotoxy(13,11);
   WRITELN('DATOS GUARDADOS CON EXITO');
   readkey;
  END
  ELSE
   begin

     clrscr;
   ESTADO_PROPIETARIO(ARCH,POS^.INFO.POS,X);

    {CAJA (14, 25, 80,29, 9);
    gotoxy(22,26);
    WRITELN('Quiere modificar algun dato?: ');
    gotoxy(22,27);
    WRITELN('(S/N):   ');
    gotoxy(29,27);
    READLN(RESPUESTA);
    TextBackground(0);
    IF RESPUESTA ='S' THEN
    begin}
    MODIFICAR_P (X);
    TextBackground(9);
    {gotoxy(22,26);
    WRITELN('Esta seguro que quiere guardar los cambios? ');
    gotoxy(22,27);
    WRITELN('(S/N):         ');
    gotoxy(29,27);
    READLN(RESPUESTA1);}
     TextBackground(0);
    //end;
    IF X.ESTADO=FALSE THEN
    BEGIN
    TextBackground(9);
    gotoxy(22,26);
    WRITELN('Esta seguro que quiere dar de alta a este usuario? ');
    gotoxy(22,27);
    WRITELN('(S/N):    ');
    gotoxy(29,27);
    READLN(RESPUESTA2);
    end;
    IF  (RESPUESTA2='S') THEN
     begin
     x.estado:=true;
     SEEK(ARCH,POS^.INFO.POS);
     WRITE(ARCH,X);
     GUARDAR2(ARCH,R_AYN,R_DNI,POS,X);
     end;
    end;
   end;
  TextBackground(0);
  END;

PROCEDURE BAJA_PROPIETARIO (VAR ARCH:T_ARCHIVO_PROPIETARIOS;VAR R_AYN,R_DNI:T_PUNT);
VAR
  X:T_DATO2;
  POS:T_PUNT;
  CLAVE:char;
  RESPUESTA:STRING;
BEGIN
  POS:=NIL;
  CLAVE:='0';
  consulta(CLAVE,POS,X,R_AYN,R_DNI);
  TextBackground(0);
   clrscr;
  IF POS=NIL THEN
  begin
  CAJA (9, 9, 60,17, 9);
  //CAJA (0, 17, 241,16, 13);
  gotoxy(22,13);
  Write('EL PROPIETARIO NO EXISTE');
  readkey;
  TextBackground(0);
  end
  ELSE
  BEGIN
  SEEK(ARCH,POS^.INFO.POS);
  READ(ARCH,X);
  IF X.ESTADO=FALSE THEN
  BEGIN
  CAJA (9, 9, 80,17, 9);
  //CAJA (0, 17, 241,5, 13);
  //CAJA (0, 17, 241,16, 13);
  gotoxy(22,13);
  WRITELN('EL USUARIO INGRESADO YA ESTA DADO DE BAJA');
  TextBackground(0);
  READKEY;
  END
  ELSE
  BEGIN
  clrscr;
  //CAJA (10, 1, 67, 25, 13);
  MOSTRAR_PROPIETARIO (X);
  gotoxy(22,26);
  WRITELN('SEGURO QUE QUIERE DAR DE BAJA ESTE PROPIETARIO?: ');
  gotoxy(22,27);
  WRITELN('(S/No): ');
  gotoxy(31,27);
  READLN(RESPUESTA);
  IF RESPUESTA ='S' THEN
  BEGIN
  TextBackground(0);
  X.ESTADO:=FALSE;
  SEEK(ARCH,POS^.INFO.POS);
  WRITE(ARCH,X);
  TextBackground(0);
  clrscr;
  {AJA (9, 9, 80,17, 9);
  gotoxy(21,12);
  WRITELN('Uuario dado de baja correctamente');
  readkey;
  TextBackground(0);}
  TextBackground(0);
  END;
  END;
  END;

  END;


PROCEDURE MODIFICAR_PROPIETARIO (VAR ARCH:T_ARCHIVO_PROPIETARIOS;VAR R_AYN,R_DNI:T_PUNT);
VAR
  POS:T_PUNT;
  X:T_DATO2;
  CLAVE:char;
  RESPUESTA: STRING;
BEGIN
  POS:=NIL;
  CLAVE:='0';
  consulta(CLAVE,POS,X,R_AYN,R_DNI);
  IF POS=NIL THEN
  begin
  clrscr;
  CAJA (10, 1, 67, 25, 13);
  Writeln('EL PROPIETARIO NO EXISTE');
  readkey;
  end
  ELSE
  BEGIN
  SEEK(ARCH,POS^.INFO.POS);
  READ(ARCH,X);
  MODIFICAR_P(X);
  SEEK(ARCH,POS^.INFO.POS);
  {gotoxy(22,26);
  WRITELN('Esta seguro que quiere guardar los cambios? ');
  gotoxy(22,27);
  WRITELN('(S/N):         ');
  gotoxy(29,27);
  READLN(RESPUESTA);
  IF RESPUESTA = 'S' THEN }
  TextBackground(0);
  WRITE(ARCH,X);
  END;
  END;

  PROCEDURE CONSULTA_PROPIETARIO (VAR ARCH:T_ARCHIVO_PROPIETARIOS;VAR R_AYN,R_DNI:T_PUNT);
  VAR
    POS:T_PUNT;
    CLAVE:char;
    X:T_DATO2;
    RESPUESTA, RESPUESTA1:STRING;
  BEGIN
    POS:=NIL;
    CLAVE:='0';
    consulta(CLAVE,POS,X,R_AYN,R_DNI);
    IF (POS=NIL) THEN
    begin
    clrscr;
    //CAJA (0, 21, 241,10, 4);
    //CAJA (0, 21, 241,20, 4);
    gotoxy(25,15);
    Writeln('EL PROPITARIO NO EXISTE EN EL SISTEMA') ;
    readkey;
    end
    ELSE
    BEGIN
    SEEK(ARCH,POS^.INFO.POS);
    READ(ARCH,X);
    TextBackground(0);
    clrscr;
    MOSTRAR_PROPIETARIO(X);
    gotoxy(34,27);
    WRITELN('PRECIONA ENTER PARA SALIR ');
    readkey;
    TextBackground(0);
    {gotoxy(12,20);
    WRITELN('Quiere realizar algun cambio? ');
    gotoxy(12,21);
    WRITELN('(S/N): ');
    gotoxy(21,21);
    READLN(RESPUESTA);
    IF RESPUESTA = 'S' THEN
    BEGIN
    MODIFICAR_P(X);
    SEEK(ARCH,POS^.INFO.POS);
    {gotoxy(12,18);
    WRITELN('Esta seguro que quiere guardar los cambios? ');
    gotoxy(12,19);
    WRITELN('(S/No): ');
    gotoxy(21,19);
    READLN(RESPUESTA1);
    IF RESPUESTA1 = 'S' THEN }
    WRITE(ARCH,X);
  END;       }
    end;
    END;
end.

