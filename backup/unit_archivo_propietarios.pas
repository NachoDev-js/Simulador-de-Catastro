unit Unit_archivo_propietarios;
interface

const
  Rutapropiedades='propiedadprueba.dat'  ;
TYPE
  t_dato2=record
     Nombre:string[40];
     apellido:string[40];
     Direccion:string[40];
     Ciudad:string[30];
     DNI:STRING[40];
     Fecha_de_nacimiento:string[10];
     Telefono:string[15];
     email:string[40];
     Numero_de_contribuyente:longint[6];
     Estado:boolean;
    end;
  t_archivo_propietarios=file of t_dato2;

PROCEDURE CREAR2(VAR ARCH:T_ARCHIVO_PROPIETARIOS);
PROCEDURE ABRIR2(VAR ARCH:T_ARCHIVO_PROPIETARIOS);
PROCEDURE CERRAR2(VAR ARCH:T_ARCHIVO_PROPIETARIOS);

implementation
PROCEDURE CREAR2(VAR ARCH:T_ARCHIVO_PROPIETARIOS);
BEGIN
ASSIGN(ARCH,Rutapropiedades);
REWRITE(ARCH);
END;
PROCEDURE ABRIR2(VAR ARCH:T_ARCHIVO_PROPIETARIOS);
BEGIN
assign(arch,Rutapropiedades);
  {$I-}
  reset(arch);
  {$I+}
if IOResult  <> 0 then
  rewrite(arch);
END;
PROCEDURE CERRAR2(VAR ARCH:T_ARCHIVO_PROPIETARIOS);
BEGIN
CLOSE(ARCH);
END;
END.
