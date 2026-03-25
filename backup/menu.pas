unit MENU;
{$codepage utf8}

interface

uses crt, procedimientos,Unit_archivo_propietarios,Unit_arbol,Unit_archivo_terreno,DISENIO, procedimientos_terrenos, procedimientos_propietarios,  lista_contenido;
PROCEDURE MENU ;
implementation
PROCEDURE MENU;
VAR
 ARCH2:T_ARCHIVO_PROPIETARIOS;
 raiz,R_AYN,R_DNI,R_FECHA, R_NPM:T_PUNT ;
 ARCH1:T_ARCHIVO_TERRENOS ;
 NUM,OP,OP1,OP2,OP3,OP4:BYTE;



BEGIN

  CREAR_ARBOL (R_AYN);
  CREAR_ARBOL (R_DNI);
  CREAR_ARBOL (R_NPM);
  CREAR_ARBOL (R_FECHA);
  ABRIR1(ARCH1);
  SEEK(ARCH1,0);
  AGREGAR_TERRENO(ARCH1,R_NPM,R_FECHA);
  ABRIR2(ARCH2);
  SEEK(ARCH2,0);
  AGREGAR_PROPIETARIO(ARCH2,R_AYN,R_DNI);
   REPEAT
   clrscr;
   CAJA (18, 5, 65, 22, 3);
   CAJA (18, 5, 65, 8, 9);
   CAJA (18, 21, 65,24, 9);
   GOTOXY (23,6);
   {MENU INICIAL}
   WRITELN ('SIMULACION DE CATASTRO');
   GOTOXY (23,9);
   TextBackground(3);
   WRITELN ('1: MANEJO PROPIETARIOS');
   GOTOXY (23,11);
   WRITELN ('2: MANEJO TERRENOS');
   GOTOXY (23,13);
   WRITELN ('3: LISTAS');
   GOTOXY (23,15);
   WRITELN ('4: COMPROBANTE');
   GOTOXY (23,17);
   WRITELN ('5: ESTADISTICAS');
   GOTOXY (23,19);
   WRITELN ('0: SALIR');
   GOTOXY (23,22);
   TextBackground(9);
   WRITELN ('INGRESE OPCION:');
   GOTOXY (39,22);
   READLN (NUM);
   TextBackground(0);

   CASE NUM OF
   1: BEGIN
       REPEAT
       VERIFICAR_DATOS (ARCH2,ARCH1, R_AYN,R_DNI,R_FECHA,R_NPM);
       CLRSCR;
       CAJA (18, 5, 65, 22, 3);
       CAJA (18, 5, 65, 8, 9);
       CAJA (18, 19, 65,22, 9);
       GOTOXY (21,6);
       {MENU PROPIETARIOS}
       GOTOXY (23,6);
       WRITELN ('MANEJO DE PROPIETARIOS');
       GOTOXY (23,9);
       TextBackground(3);
       WRITELN ('1: ALTA DE PROPIETARIO');
       GOTOXY (23,11);
       WRITELN ('2: BAJA DE PROPIETARIO');
       GOTOXY (23,13);
       WRITELN ('3: MODIFICACIÓN DE DATOS DE PROPIETARIO');
       GOTOXY (23,15);
       WRITELN ('4: CONSULTA DE DATOS DE PROPIETARIO');
       GOTOXY (23,17);
       WRITELN ('0: SALIR');
       GOTOXY (23,20);
       TextBackground(9);
       WRITELN ('INGRESE OPCION:');
       GOTOXY (39,20);
       READLN (OP);
       TextBackground(0);
       CLRSCR;
       CASE OP OF
        1:ALTA_PROPIETARIO (ARCH2,R_AYN,R_DNI);
        2:BAJA_PROPIETARIO (ARCH2,R_AYN,R_DNI);
        3:MODIFICAR_PROPIETARIO (ARCH2,R_AYN,R_DNI);
        4:CONSULTA_PROPIETARIO (ARCH2,R_AYN,R_DNI);
       end;
       until OP=0;
     END;
   2: BEGIN
      REPEAT
      VERIFICAR_DATOS (ARCH2,ARCH1, R_AYN,R_DNI,R_FECHA,R_NPM);
      CLRSCR;
      CAJA (18, 5, 65, 22, 3);
      CAJA (18, 5, 65, 8, 9);
      CAJA (18, 19, 65,22, 9);
      GOTOXY (28,6);
      {MENU TERRENOS}
      WRITELN ('MANEJO DE TERRENOS');
      GOTOXY (23,9);
      TextBackground(3);
      WRITELN ('1.ALTA DE TERRENO');
      GOTOXY (23,11);
      WRITELN ('2.BAJA DE TERRENO');
      GOTOXY (23,13);
      WRITELN ('3.MODIFICACION DE TERRENO');
      GOTOXY (23,15);
      WRITELN ('4.CONSULTA DE TERRENO');
      GOTOXY (23,17);
      WRITELN ('0: SALIR');
      GOTOXY (23,20);
      TextBackground(9);
      WRITELN ('INGRESE OPCION:');
      GOTOXY (44,20);
      READLN (OP1);
      TextBackground(0);
      CLRSCR;

      CASE OP1 OF
      1: ALTA_TERRENO(ARCH1,R_NPM,R_FECHA);
      2: BEGIN
         BAJA_TERRENO(ARCH1,R_NPM);
         END;
      3: MODIFICACION_TERRENOS (ARCH1,R_NPM);
      4: CONSULTA_TERRENO(ARCH1, R_NPM);
      END;
      CLRSCR;
      UNTIL OP1=0;
     END;
   3: BEGIN
      REPEAT
      CLRSCR;
      CAJA (18, 5, 85, 22, 3);
      CAJA (18, 5, 85, 8, 9);
      CAJA (18, 20, 85,23, 9);
      GOTOXY (23,6);
      {MENU LISTAS}
      WRITELN ('LISTAS');
      GOTOXY (23,9);
      TextBackground(3);
      WRITELN ('1.LISTADO ORDENADO POR APELLIDO Y NOMBRE DE CONTRIBUYENTES');
      GOTOXY (23,12);
      WRITELN ('2.LISTADO ORDENADO POR FECHA DE INSCRIPCIONES EN UN AÑO');
      GOTOXY (23,15);
      WRITELN ('3.LISTADO ORDENADO POR ZONAS DE TODOS LOS TERRENOS');
      GOTOXY (23,18);
      WRITELN ('0: SALIR');
      GOTOXY (23,21);
      TextBackground(9);
      WRITELN ('INGRESE OPCION:');
      GOTOXY (39,21);
      READLN (OP2);
      TextBackground(0);
      CLRSCR;


      CASE OP2 OF
      1: listado_apynom (arch2,arch1,R_AYN,R_DNI);
      2: listado_fecha (arch1,arch2);
      3: listado_zona (arch1,arch2);
      end;
      until OP2=0;
      END;

   4:begin

      COMPROBANTE (ARCH1,ARCH2);
      TextColor(15);
      TextBackground(0);
      end;
   5:begin
      REPEAT
      CLRSCR;
       CAJA (18, 5, 80, 22, 3);
       CAJA (18, 5, 80, 8, 9);
       CAJA (18, 19, 80,22, 9);
      {MENU ESTADISTICAS}
      GOTOXY (23,6);
      WRITELN ('ESTADISTICAS');
      GOTOXY (23,9);
      TextBackground(3);
      WRITELN ('1: CANTIDAD DE INSCRIPTOS ENTRE DOS FECHAS');
      GOTOXY (23,11);
      WRITELN ('2: PORCENTAJE DE PROPIETARIOS CON MAS DE UNA PROPIEDAD');
      GOTOXY (23,13);
      WRITELN ('3: PORCENTAJE DE PROPIETARIOS POR TIPO DE EDIFICIO');
      GOTOXY (23,15);
      WRITELN ('4: CANTIDAD DE PROPIETARIOS DADOS DE BAJA');
      GOTOXY (23,17);
      WRITELN ('0: SALIR');
      GOTOXY (23,20);
      TextBackground(9);
      WRITELN ('INGRESE OPCION:');
      GOTOXY (39,20);
      READLN (OP4);
      TextBackground(0);
      CLRSCR;
      CASE OP4 OF
      1: INSCRIPCIONES_TIEMPO(ARCH1);
      2: PORCENTAJE_PROPIEDADES(ARCH2,ARCH1);
      3: PORCENTAJE_TIPO (ARCH1);
      4: PORCENTAJE_BAJAS(ARCH2);
      end;
      UNTIL OP4=0;
      CLRSCR;
      END;
   END;
     until NUM=0 ;
     CERRAR1(ARCH1);
     CERRAR2(ARCH2);
 END;


end.
