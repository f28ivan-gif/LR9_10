var
  c: array of array of integer; 
  e: array of integer;          
  i, j: integer;
function CreateMatrix(tu, ru: integer): TArray<TArray<integer>>;
var
  i, j: integer;
begin
  SetLength(Result, tu, ru);
  Randomize;
  for i := 0 to tu - 1 do
    for j := 0 to ru - 1 do
      Result[i][j] := Random(21) - 10; 
end;
function MakeArray(c: TArray<TArray<integer>>): TArray<integer>;
var
  i, j: integer;
  found: integer;
begin
  SetLength(Result, Length(c));
  for i := 0 to Length(c) - 1 do
  begin
    found := 0;
    for j := 0 to Length(c[i]) - 1 do
    begin
      if Abs(c[i][j]) > 4 then
      begin
        found := c[i][j];
        Break;
      end;
    end;
    Result[i] := found;
  end;
end;
begin
  c := CreateMatrix(6, 8);
  e := MakeArray(c);
  Writeln('Двумерный массив 6x8:');
  for i := 0 to Length(c) - 1 do
  begin
    for j := 0 to Length(c[i]) - 1 do
      Write(c[i][j]:4);
    Writeln;
  end;
  Writeln('Одномерный массив:');
  for i := 0 to Length(e) - 1 do
    Write(e[i], ' ');
  Readln;
end.