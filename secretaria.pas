Program secretaria;
const 
  fin='fin'
type
  sitio = record
    nombre: string;
    prov: string;
    cantAct: integer;
    cantVis: integer;
  end;
var
  sitioTur: sitio;
  max,cantidad: integer;
  nomMax, provActual: string;
procedure leerRegistro (var s:sitio); begin
  With s do begin
    write('Provincia: ');
    readln(prov);
    if (prov <> fin) then begin
      write('Nombre: '); readln(nombre); 
      write('Actividades: '); readln(cantAct); 
      write('Visitantes: '); readln(cantVis);
    end;
  end;
end;
procedure actualizarMax(cantAct:integer; nombreAct:string; var max:integer; var nommax:string); begin
if (cantAct > max) then begin
  max:= cantAct;
  nommax:= nombreAct;
end;
end; //procedure actualizarMax
begin //Programa Principal
  nomMax:= '';
  max:= -1;
  leerRegistro(sitioTur); {Se lee el registro}
  while (sitioTur.prov <> fin) do begin
    provActual:= sitioTur.prov;
    cantidad:=0;
    while (sitioTur.prov = provActual) do begin
      cantidad:= cantidad + sitioTur.cantVis;
      leerRegistro(sitioTur);
    end;//2º while
    actualizarMax(cantidad, provActual, max, nomMax);
end;//1º while fin
writeln(‘Prov con mayor cant. de visitantes es: ', nomMax);
end.
