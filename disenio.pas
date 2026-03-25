unit DISENIO;
{$mode ObjFPC}{$H+}

interface

uses
  CRT;
PROCEDURE CAJA (x1, y1, x2, y2, color:byte);
implementation
{PROCEDURE CAJA (x1, y1, x2, y2, color:byte);
var
i:byte;
begin
 textcolor (color);
 for i:= y1 to y2 do
 begin
   gotoxy (x1,i);
   write ('|');
   gotoxy (x2,i);
   write ('|');
 end;
 for i:=x1+1 to x2-1 do
 begin
   gotoxy (i,y1-1);
   write ('');
   gotoxy (i,y2);
   write ('_');
 end;
 textcolor (white);
 end;}
procedure caja(x1,y1,x2,y2,color:byte);
var aux,q,q1,w1,w:byte;
control:boolean;
begin
aux:=x1;
q:=0; q1:=30;
w:=0;  w1:=30;
{control:=true;
while control=true do
begin
     textbackground(white); gotoxy(q,w); write(' ');
     inc(q);
     if q1=q then
     begin
          inc(w);
          x1:=aux;
          if w1=w then
          begin
               control:=false;
          end;
     end;
     end;}
TextBackground(white);
control:=true;
while control=true do
begin
     textbackground(color); gotoxy(x1,y1); write(' ');
     inc(x1);
     if x1=x2 then
     begin
          inc(y1);
          x1:=aux;
          if y1=y2 then
          begin
               control:=false;
          end;
     end;

    end;
end;{
procedure CAJA(x1, y1, x2, y2, color: Byte);
var
  i: Byte;
begin
  textcolor(color);

  // Dibujar lados verticales de la caja
  for i := y1 to y2 do
  begin
    gotoxy(x1, i);
    write('|');
    gotoxy(x2, i);
    write('|');
  end;

  // Dibujar línea superior de la caja
  gotoxy(x1, y1);
  for i := x1 + 1 to x2 - 1 do
    write('_');

  // Dibujar línea inferior de la caja
  gotoxy(x1, y2);
  for i := x1 + 1 to x2 - 1 do
    write('_');

  textcolor(white);
end;
{PROCEDURE CAJA (x1, y1, x2, y2, color: byte);
VAR
  i, j: byte;
  s: string;
BEGIN
  // Construye la parte horizontal de la caja
  s := '';
  for i := x1 + 1 to x2 - 1 do
  BEGIN
    if (i <> x1 + 1) AND (i <> x2 - 1) THEN
    BEGIN
      s := s + ' ';
    END
    ELSE
    BEGIN
      s := s + '_';
    END;
  END;   }

  // Dibuja la parte horizontal de la caja
  textcolor(color);
  gotoxy(x1, y1);
  write(s);

  // Construye la parte vertical de la caja
  s := '';
  for i := y1 + 1 to y2 - 1 do
  BEGIN
    if (i <> y1 + 1) AND (i <> y2 - 1) THEN
    BEGIN
      s := s + '|';
    END
    ELSE
    BEGIN
      s := s + ' ';
    END;
  END;

  // Dibuja la parte vertical de la caja
  gotoxy(x1, y1 + 1);
  write(s);

  textcolor(white);
END; }
end.

