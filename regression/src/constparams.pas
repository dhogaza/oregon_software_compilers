type str=string[255];
  stdstr = packed array[1..3] of char;

var v1,v2: stdstr;

procedure p(const s:str);
begin
  writeln(s);
end;

procedure p1(const s:packed array[i..j:integer] of char);
  var ch: char;
begin
  writeln(s[i]);
end;

procedure p2(const i: integer);
begin
  writeln(i);
end;

procedure p3(const a,b:packed array[l..h:integer] of char);
var i: integer;
begin
  for i := l to h do write(a[i]:2, b[i]);
  writeln;
end;

begin
  p('xyz');
  p1('abc');
  p2(42);
  v1 := 'abc';
  v2 := 'def';
  p3(v1,v2);
end.
