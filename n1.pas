var
  a: array of integer;   { глобальная переменная }
  n, i: integer;
  b: integer;
function lol(var arr: array of integer): integer;
{ формальный параметр: arr }
{ параметры передаются по ссылке (var) }
var
  d: integer;             { локальная переменная  }
  idx: integer;           
  x: integer;             
  found_even: boolean;    
begin
  d := 1; {передача по значению}
  found_even := false;
  for idx := 0 to Length(arr) - 1 do
  begin
    x := arr[idx];
    if (x mod 2 = 0) then
    begin
      d := d * x;
      found_even := true;
    end;
  end;

  if not found_even then
    lol := 0
  else
    lol := d;
end;
begin
  write('Введите количество элементов массива: ');
  readln(n);
  setlength(a, n);
  for i := 0 to n - 1 do
  begin
    write('Введите элемент ', i + 1, ': ');
    readln(a[i]);
  end;
  { фактический параметр }
  b := lol(a); { передача по ссылке }
  writeln;
  write('Массив: ');
  for i := 0 to n - 1 do
    write(a[i], ' ');
  writeln;
  writeln('Произведение чётных элементов: ', b);
  readln;
end.