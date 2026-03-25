unit procedimientos_listas;

interface

uses
  crt, unit_archivo_terreno, unit_archivo_propietarios, lista_contenido;

procedure listado_apynom (var arch_prop:t_archivo_propietarios;var arch_terr:t_archivo_terrenos);
{procedure listado_zona (var arch:t_archivo_terrenos);}
procedure listado_fecha (var arch:t_archivo_terrenos);

implementation

procedure listado_apynom (var arch_prop:t_archivo_propietarios;var arch_terr:t_archivo_terrenos );
var
   x: t_dato2;
   z: t_dato1;
   l_prop:t_lista_prop;
   l:t_lista_ter;
begin
crear_lista_prop(l_prop);
seek (arch_prop,0);
while not eof(arch_prop) do
    begin
     read(arch_prop,x);
     if x.estado = true then
        agregar_persona (l_prop,x);
    end;
primero_prop(l_prop);
seek (arch_terr,0);
crearlista_ter(l);
While not fin_prop(l_prop)DO
    BEGIN
    SEEK(ARCH_TERR,0);
    WHILE not eof(arch_terr) do
          begin
          read(arch_terr,z);
          If z.numero_de_contribuyente = l_prop.act^.info.numero_de_contribuyente then
          agregar(l,z);
          end;
    siguiente_prop(l_prop);
    end;
recorrer_prop(l_prop,X);
 end;

{procedure listado_zona ( var arch:t_archivo_terrenos);
var
   x: t_dato1;
   l:t_lista_ter;
begin
crearlista_ter(l);
seek (arch,0);
while (not EOF(arch)) do
   BEGIN
    Read(arch,x);
    agregar_zona (l,x);
    end;
recorrer_terreno(l,x);
readkey;
end;
procedure listado_fecha (var arch:t_archivo_terrenos);
var
 x: t_dato1;
 anio:string;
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
       read(arch,x);
       if copy(x.FECHA_INSCRIPCION,1,4)= anio then
       agregar_fecha (l,x);
       end;
 recorrer_terreno (l,x);
 readkey;
 end;  }
end.

