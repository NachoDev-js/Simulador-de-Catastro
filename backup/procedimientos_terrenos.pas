unit procedimientos_terrenos;

{$mode ObjFPC}{$H+}
{$codepage utf8}

interface

uses
  unit_archivo_terreno,crt,unit_arbol, procedimientos,COLAS,DISENIO,SysUtils;
PROCEDURE ALTA_TERRENO (VAR ARCH:T_ARCHIVO_TERRENOS;VAR R_NPM, r_FECHA:T_PUNT);
PROCEDURE BAJA_TERRENO (VAR ARCH:T_ARCHIVO_TERRENOS; VAR R_NPM:T_PUNT);
PROCEDURE MODIFICACION_TERRENOS (VAR ARCH:T_ARCHIVO_TERRENOS;R_NPM:T_PUNT);
PROCEDURE CONSULTA_TERRENO (VAR ARCH:T_ARCHIVO_TERRENOS;R_NPM:T_PUNT);


implementation


 PROCEDURE BUSQUEDA_TERRENO (VAR POS:T_PUNT;VAR numeroMesura:string;VAR R_NPM:T_PUNT);
BEGIN
 CAJA (9, 9, 100,17, 9);
 GOTOXY (22,13);
 WRITELN(' INGRESE NUMERO DE PLANO DE MESURA DEL TERRENO: ');
 GOTOXY (70,13);
 READLN(numeroMesura);
  TextBackground(0);
 CLRSCR;
 POS :=PREORDEN(R_NPM, numeroMesura);
END;

PROCEDURE MOSTRAR_TERRENO (X:T_DATO1);
BEGIN
  clrscr;
  CAJA (14, 2, 80, 28, 3);
  CAJA (14, 2, 80, 5, 9);
  CAJA (14, 26, 80,29, 9);
  TextBackground(3);
  gotoxy(22,7);
  WRITELN('Numero de contribuyente: ',X.Numero_de_contribuyente);
  gotoxy(22,9);
  WRITELN('Numero de plano de mensura: ',X.Numero_de_mensura);
  gotoxy(22,11);
  WRITELN('Avaluo: ',X.Avaluo);
  gotoxy(22,13);
  WRITELN('Domicilio parcelario: ',X.Domicilio_parcelario);
  gotoxy(22,15);
  WRITELN('fecha de inscripcion: ',X.fecha_inscripcion);
  gotoxy(22,17);
  WRITELN('Superficie del terreno: ',X.superficie);
  gotoxy(22,19);
  WRITELN('Zona: ',X.Zona);
  gotoxy(22,21);
  WRITELN('tipo de edificacion: ',X.TIPO);
END;

PROCEDURE MODIFICAR_T (VAR X:T_DATO1);
VAR
 OP:BYTE;
BEGIN
  repeat
  clrscr;
  TextBackground(0);
  clrscr;
  CAJA (14, 2, 85, 26, 3);
  CAJA (14, 2, 85, 5, 9);
  CAJA (14, 23, 85,26, 9);
  GOTOXY (22,3);
  WRITELN('Elija el campo a modificar');
  TextBackground(3);
  GOTOXY (22,6);
  WRITELN('1) Numero de plano de mensura: ',X.Numero_de_mensura);
  GOTOXY (22,8);
  WRITELN('2) Numero de contribuyente: ',X.Numero_de_contribuyente);
  GOTOXY (22,10);
  WRITELN('3) Fecha de inscripcion: ',X.fecha_inscripcion);
  GOTOXY (22,12);
  WRITELN('4) Domicilio parcelario: ',X.Domicilio_parcelario);
  GOTOXY (22,14);
  WRITELN('5) Superficie del terreno: ',X.superficie);
  GOTOXY (22,16);
  WRITELN('6) Zona: ',X.ZONA);
  GOTOXY (22,18);
  WRITELN('7) Tipo de edificacion: ',X.TIPO);
  GOTOXY (22,20);
  WRITELN('0) Salir');
  TextBackground(9);
  GOTOXY (22,24);
  WRITELN('Respuesta: ');
  GOTOXY (33,24);
  READLN(OP);
  CASE OP OF
  1:BEGIN
  GOTOXY (22,24);
  WRITELN('Ingrese el nuevo numero de plano de mensura: ');
  GOTOXY (67,24);
  READLN(X.Numero_de_mensura);
  END;
  2:BEGIN
  GOTOXY (22,24);
  WRITELN('Ingrese el nuevo numero de contribuyente: ');
  GOTOXY (64,24);
  READLN(X.Numero_de_contribuyente);
  END;
  3:BEGIN
  GOTOXY (22,24);
  WRITELN('Ingrese la nueva fecha de inscripcion (aaaa/mm/dd): ');
  GOTOXY (74,24);
  READLN(X.fecha_inscripcion);
  WHILE COMPROBAR_FECHA(X.FECHA_INSCRIPCION)=FALSE DO
   BEGIN
    GOTOXY (22,25);
    WRITELN('La fecha ingresada no es valida');
    GOTOXY (22,24);
    WRITELN('Ingrese la nueva fecha de inscripcion (aaaa/mm/dd):                                            ');
    GOTOXY (74,24);
    READLN(X.FECHA_INSCRIPCION);
   end;
  END;
  4:BEGIN
  GOTOXY (22,24);
  WRITELN('Ingrese el nuevo domicilio parcelario: ');
  GOTOXY (61,24);
  READLN(X.Domicilio_parcelario);
  END;
  5:BEGIN
  GOTOXY (22,24);
  WRITELN('Ingrese la nueva superficie de terreno: ');
  GOTOXY (62,24);
  READLN(X.superficie);
  WHILE COMPROBAR_SUPERFICIE(X.SUPERFICIE)=FALSE DO
   BEGIN
    GOTOXY (22,25);
    WRITELN('La superficie ingresada no es valida');
    GOTOXY (22,24);
    WRITELN('Ingrese la nueva superficie:                                            ');
    GOTOXY (74,24);
    READLN(X.SUPERFICIE);
   end;
  END;
  6:BEGIN
  GOTOXY (22,24);
  WRITELN('Ingrese el nuevo numero de zona: ');
  GOTOXY (55,24);
  READLN(X.Zona);
  WHILE COMPROBAR_ZONA(X.ZONA)=FALSE DO
   BEGIN
    GOTOXY (22,25);
    WRITELN('La zona ingresada no es valida');
    GOTOXY (22,24);
    WRITELN('Ingrese la nueva zona:                                            ');
    GOTOXY (74,24);
    READLN(X.zona);
   end;
  END;
  7:BEGIN
  GOTOXY (22,24);
  WRITELN('Ingrese el nuevo tipo de edificio: ');
  GOTOXY (57,24);
  READLN(X.TIPO);
  WHILE COMPROBAR_ZONA(X.TIPO)=FALSE DO
   BEGIN
    GOTOXY (22,25);
    WRITELN('El tipo ingresado no es valido');
    GOTOXY (22,24);
    WRITELN('Ingrese el nuevo tipo:                                            ');
    GOTOXY (74,24);
    READLN(X.TIPO);
   end;
  END;
  END;
  until OP=0;
end;
function cargar_tipo_edificacion(): string;
var
 tipo:string;
begin
clrscr;
//CAJA (2, 2, 120, 27, 13);
//CAJA (2, 2, 120, 5, 13);
//CAJA (2, 2, 120, 2, 13);
//CAJA (2, 30, 55,20, 13);
GOTOXY(50, 4);
WRITELN('Tipo de edificaciones');
GOTOXY(4, 7);
WRITELN('TIPO 1 - edificios en altura o de varios pisos (departamentos, oficinas, etc.) - casa habitación lujosa - hoteles - ');
GOTOXY(13,8);
WRITELN('cines - teatros de lujo - galerías comerciales - confiterías- clubes de lujo');
GOTOXY(4, 10);
WRITELN('TIPO 2 - edificios en altura o de varios pisos (departamentos, oficinas, etc.) - casa habitación - hoteles - ');
GOTOXY(13, 11);
WRITELN('hospitales - sanatorios - cines - teatros - galerías comerciales - confiterías - clubes - escuelas ');
GOTOXY(13, 12);
WRITELN('de categoría - oficinas y negocios. revestimientos exteriores imitación piedra, lajas, venecita, ');
GOTOXY(13,13);
WRITELN('fulget o similar, ladrillos vistos o venecianos. revestimientos');
GOTOXY(4, 15);
WRITELN('TIPO 3 - edificio de planta baja y hasta 3 pisos - unidades de vivienda normalizadas en altura o planta baja -');
GOTOXY(13,16);
WRITELN('hoteles - cines - teatros - clubes - casa habitación - oficinas - negocios y/o comercios - unidades ');
GOTOXY(13,17);
WRITELN('sanitarias - garages y/o cocheras - pileta de natación.');
GOTOXY(4, 19);
WRITELN('TIPO 4 - casa habitación - unidades de vivienda normalizada -hoteles - cines - clubes modestos - escuelas y/o');
GOTOXY(13,20);
WRITELN('colegios - oficinas - negocios y/o comercios - unidades sanitarias - garages y/o cocheras - ');
GOTOXY(13, 21);
WRITELN('establecimientos industriales.');
GOTOXY(4, 23);
WRITELN('TIPO 5 - casa habitación mínima - prefabricadas de calidad - clubes modestos - escuelas y/o colegios modestos - ');
GOTOXY(13,24);
WRITELN ('establecimientos industriales - talleres y fábricas');
GOTOXY(4, 26);
WRITELN('INGRESE EL TIPO DE EDIFICACION: ');
GOTOXY(36, 26);
READLN(TIPO);
CARGAR_TIPO_EDIFICACION:=TIPO;
end;

PROCEDURE CARGAR_TERRENO (VAR ARCH:T_ARCHIVO_TERRENOS;VAR R_NPM,R_FECHA,POS:T_PUNT;numeroMesura:string;VAR X:T_DATO1);
 VAR
   resp, RESPUESTA1:string;
 BEGIN
   CAJA (14, 2, 85, 26, 3);
   CAJA (14, 2, 85, 4, 9);
   CAJA (14, 23, 85,26, 9);
   TextBackground(3);
   gotoxy(22,5);
   WRITELN('Numero de contribuyente: ');
   gotoxy(47,5);
   READLN(X.Numero_de_contribuyente);
   gotoxy(22,7);
   WRITELN('Fecha de inscripción (aaaa/mm/dd): ');
   gotoxy(57,7);
   READLN(X.fecha_inscripcion);
   WHILE COMPROBAR_FECHA(X.FECHA_INSCRIPCION)=FALSE DO
   BEGIN
    GOTOXY (22,8);
    WRITELN('La fecha ingresada no es valida');
    GOTOXY (22,7);
    WRITELN('Ingrese la nueva fecha de inscripcion:                      ');
    GOTOXY (61,7);
    READLN(X.FECHA_INSCRIPCION);
    GOTOXY (22,7);
    WRITELN('                                                      ');
    GOTOXY (22,8);
    WRITELN('                                                      ');
   end;
   gotoxy(22,7);
   WRITELN('Fecha de inscripción (aaaa/mm/dd): ',x.fecha_inscripcion);
   gotoxy(22,9);
   WRITELN('Domicilio parcelario: ');
   gotoxy(45,9);
   READLN(X.Domicilio_parcelario);
   gotoxy(22,11);
   WRITELN('Superficie del terreno: ');
   gotoxy(46,11);
   READLN(X.superficie);
   WHILE COMPROBAR_SUPERFICIE(X.SUPERFICIE)=FALSE DO
   BEGIN
    GOTOXY (22,12);
    WRITELN('La superficie ingresada no es valida');
    GOTOXY (22,11);
    WRITELN('Ingrese la nueva superficie:                      ');
    GOTOXY (51,11);
    READLN(X.SUPERFICIE);
    GOTOXY (22,11);
    WRITELN('                                                      ');
    GOTOXY (22,12);
    WRITELN('                                                      ');
   end;
   gotoxy(22,11);
   WRITELN('Superficie del terreno: ',x.superficie);
   gotoxy(22,13);
   WRITELN('Zona: ');
   gotoxy(28,13);
   READLN(X.zona);
    WHILE COMPROBAR_ZONA(X.ZONA)=FALSE DO
   BEGIN
    GOTOXY (22,14);
    WRITELN('La zona ingresada no es valida');
    GOTOXY (22,13);
    WRITELN('Ingrese la nueva zona:                      ');
    GOTOXY (46,13);
    READLN(X.ZONA);
    GOTOXY (22,13);
    WRITELN('                                                      ');
    GOTOXY (22,14);
    WRITELN('                                                      ');
   end;
   gotoxy(22,13);
   WRITELN('Zona: ',X.ZONA,'    ');
   gotoxy(22,15);
   WRITELN('Tipo de edificacion: ');
   gotoxy(43,15);
   x.TIPO:=cargar_tipo_edificacion();
   WHILE COMPROBAR_ZONA(X.tipo)=FALSE DO
   BEGIN
    GOTOXY (4,27);
    WRITELN('El tipo ingresado no es valido');
    GOTOXY(4, 26);
    WRITELN('Ingrese el nuevo tipo:                      ');
    GOTOXY(27, 26);
    READLN(X.TIPO);
    GOTOXY(4, 26);
    WRITELN('                                                      ');
    GOTOXY(4, 27);
    WRITELN('                                                      ');
   end;
   gotoxy(22,15);
   WRITELN('Tipo: ',X.TIPO,'    ');
   //READLN(X.TIPO);
   X.Numero_de_mensura:=numeroMesura;
   X.AVALUO:= AVALUO(X);
   TextBackground(0);
   MOSTRAR_TERRENO(X);
   readkey;
   TextBackground(0);
   {gotoxy(22,20);
   writeln('Quiere modificar algun dato? (S/No): ');
   gotoxy(60,20);
   readln(resp);
   if resp='S' then
   MODIFICAR_T(X);}
   {gotoxy(12,22);
   WRITELN('Esta seguro que quiere dar de alta el terreno? ');
   gotoxy(12,23);
   WRITELN('(S/No): ');
   gotoxy(21,23);
   READLN(RESPUESTA1);
   IF RESPUESTA1 = 'S' THEN
   BEGIN  }
   SEEK(ARCH,FILESIZE(ARCH));
   WRITE(ARCH,X);
   CARGAR_ARBOL (R_NPM,FILESIZE(ARCH)-1, X.Numero_de_mensura);
   CARGAR_ARBOL(R_FECHA, FILESIZE(ARCH)-1, X.FECHA_INSCRIPCION);
   POS :=PREORDEN(R_NPM, X.Numero_de_mensura);
   clrscr;
 end;

PROCEDURE ALTA_TERRENO (VAR ARCH:T_ARCHIVO_TERRENOS;VAR R_NPM, R_FECHA:T_PUNT);
VAR
 X:T_DATO1;
 POS:t_punt;
 RESPUESTA,RESPUESTA1,numeroMesura:STRING;

BEGIN
 POS:=NIL;
 NUMEROMESURA:='';
 BUSQUEDA_TERRENO(POS,numeroMesura,R_NPM);
 IF POS=NIL THEN
 BEGIN
  CARGAR_TERRENO(ARCH,R_NPM,R_FECHA,POS,numeroMesura,X);
  SEEK(ARCH, POS^.INFO.POS);
  WRITE(ARCH, X);

 END
 ELSE
  BEGIN
   CAJA (9, 9, 100,17, 9);
   gotoxy(23,11);
   WRITELN('El terreno ingresado ya esta cargado en el sistema');
   gotoxy(31,13);
   WRITELN('Precione ENTER para ver los datos');
   readkey;
   TextBackground(0);
   SEEK(ARCH,POS^.INFO.POS);
   READ(ARCH,X);
   MOSTRAR_TERRENO(X);
   TextBackground(9);
   gotoxy(22,27);
   WRITELN('Quiere modificar algun dato?: ');
   gotoxy(52,27);
   READLN(RESPUESTA);
   TextBackground(0);
   IF RESPUESTA ='S' THEN
   begin
   MODIFICAR_T (X);
   {gotoxy(12,18);
   WRITELN('Esta seguro que quiere guardar los cambios? ');
   gotoxy(12,19);
   WRITELN('(S/No): ');
   gotoxy(21,19);
   READLN(RESPUESTA1);
   IF RESPUESTA1 = 'S' THEN
   BEGIN}
   SEEK(ARCH, POS^.INFO.POS);
   WRITE(ARCH, X);
   TextBackground(0);
   end;
  end;

 END;
PROCEDURE BAJA_TERRENO (VAR ARCH:T_ARCHIVO_TERRENOS;VAR R_NPM:T_PUNT);
  VAR
    POS:t_punt;
    BUSCADO,RESPUESTA1:string;
    Q:T_COLA;
    X:T_DATO1;
  BEGIN
    POS:=NIL;
    BUSCADO:='';
    CLRSCR;
    //CAJA (0, 17, 241,5, 13);
    //CAJA (0, 17, 241,16, 13);
    gotoxy(17,12);
    BUSQUEDA_TERRENO (POS,BUSCADO,R_NPM);
    IF POS<>NIL THEN
    BEGIN
    SEEK(ARCH,POS^.INFO.POS);
    READ(ARCH,X);
    MOSTRAR_TERRENO(x);
    gotoxy(12,18);
    WRITELN('Esta seguro que quiere dar de baja el terreno? ');
    gotoxy(12,19);
    WRITELN('(S/N): ');
    gotoxy(21,19);
    READLN(RESPUESTA1);
    IF RESPUESTA1 = 'S' THEN
    begin
    GUARDAR_INFO(ARCH,POS^.INFO.POS,Q);
    ARCHIVO_NUEVO(ARCH,Q);
    CLRSCR ;
    //CAJA (0, 17, 241,5, 13);
    //CAJA (0, 17, 241,16, 13);
    gotoxy(17,12);
    WRITELN('TERRENO DADO DE BAJA CORRECTAMENTE');
    READKEY;
    end;
    END
    ELSE
    BEGIN
    CLRSCR;
    //CAJA (0, 17, 241,5, 13);
    //CAJA (0, 17, 241,16, 13);
    gotoxy(25,12);
    WRITELN('No se encontro el terreno');
    END;
    READKEY;
    END;

PROCEDURE MODIFICACION_TERRENOS (VAR ARCH:T_ARCHIVO_TERRENOS; R_NPM:T_PUNT);
var
  x:t_dato1;
  pos:T_PUNT;
  BUSCADO,respuesta:STRING;
 BEGIN
   pos:=nil;
   BUSCADO:='';
   //CAJA (0, 21, 241,10, 19);
   //CAJA (0, 21, 241,20, 19);
   GOTOXY (40,15);
   BUSQUEDA_TERRENO(POS,BUSCADO,R_NPM);
   IF POS<>NIL THEN
   BEGIN
   SEEK(ARCH,POS^.INFO.POS);
   READ(ARCH,X);
   MODIFICAR_T(X);
   X.AVALUO:=AVALUO(X);
   {gotoxy(12,18);
   WRITELN('Esta seguro que quiere guardar los cambios?');
   gotoxy(12,19);
   WRITELN('(S/N): ');
   gotoxy(21,19);
   READLN(RESPUESTA);
   IF RESPUESTA='S' THEN
   BEGIN }
   SEEK(ARCH,POS^.INFO.POS);
   WRITE(ARCH,X);
   TextBackground(0);
   end
   ELSE
   BEGIN
   CLRSCR;
   CAJA (9, 9, 100,17, 9);
   gotoxy(38,12);
   WRITELN('EL TERRENO INGRESADO NO EXISTE')  ;
   READKEY;
   TextBackground(0);
   END;
   end;


PROCEDURE CONSULTA_TERRENO (VAR ARCH:T_ARCHIVO_TERRENOS; R_NPM:T_PUNT);
VAR
  X:T_DATO1;
  POS:T_PUNT;
  BUSCADO, RESPUESTA, RESPUESTA1:STRING;
BEGIN
  POS:=NIL;
  BUSCADO:='';
  //CAJA (0, 21, 241,10, 19);
  //CAJA (0, 21, 241,20, 19);
  GOTOXY (40,15);
  BUSQUEDA_TERRENO(POS,BUSCADO,R_NPM);
  SEEK(ARCH,0);
  READ(ARCH,X);
  IF POS<>NIL THEN
  BEGIN
  SEEK(ARCH,POS^.INFO.POS);
  READ(ARCH,X);
  MOSTRAR_TERRENO(X);
  TextBackground(9);
  gotoxy(34,27);
  WRITELN('PRECIONA ENTER PARA SALIR ');
  TextBackground(0);
  {gotoxy(44,20);
  READLN(RESPUESTA);
  IF RESPUESTA ='S' THEN
  begin
  MODIFICAR_T (X);
  {gotoxy(12,18);
  WRITELN('Esta seguro que quiere guardar los cambios? ');
  gotoxy(12,19);
  WRITELN('(S/N): ');
  gotoxy(21,19);
  READLN(RESPUESTA1);
  IF RESPUESTA1 = 'S' THEN
  BEGIN }
  SEEK(ARCH, POS^.INFO.POS);
  WRITE(ARCH, X);
  end; }
  END
  ELSE
  BEGIN
  clrscr;
  //CAJA (0, 21, 241,10, 4);
  //CAJA (0, 21, 241,20, 4);
  gotoxy(45,15);
  WRITELN('EL TERRENO INGRESADO NO EXISTE')  ;
  END;
  readkey;

END;
end.

