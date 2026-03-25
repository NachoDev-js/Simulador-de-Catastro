unit Unit_archivo_terreno;
interface
const
  Rutaterrenos='terrenoprueba1.dat' ;
  TYPE
  t_dato1=record
     Numero_de_contribuyente:string[6];
     Numero_de_mensura:STRING [6];
     Avaluo:integer;
     Domicilio_parcelario:string[40];
     fecha_inscripcion:STRING[10];
     superficie:string[10];
     zona:string[2];
     TIPO:string[2];
     end;
  T_ARCHIVO_TERRENOS=file of t_dato1;

PROCEDURE CREAR1(VAR ARCH:T_ARCHIVO_TERRENOS);
PROCEDURE ABRIR1(VAR ARCH:T_ARCHIVO_TERRENOS);
PROCEDURE CERRAR1(VAR ARCH:T_ARCHIVO_TERRENOS);

implementation
PROCEDURE CREAR1(VAR ARCH:T_ARCHIVO_TERRENOS);
BEGIN
ASSIGN(ARCH,Rutaterrenos);
REWRITE(ARCH);
END;
PROCEDURE ABRIR1(VAR ARCH:T_ARCHIVO_TERRENOS);
BEGIN
ASSIGN(ARCH,Rutaterrenos);
{$I-}
RESET(ARCH);
{$I+}
IF IORESULT <> 0 THEN
REWRITE (ARCH);
END;
PROCEDURE CERRAR1(VAR ARCH:T_ARCHIVO_TERRENOS);
BEGIN
CLOSE(ARCH);
END;
end.



