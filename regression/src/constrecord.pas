type
  t = record
    r:record a,b:integer end;
    i:char;
    j:integer;
    case b: boolean of
    true: (k,l: char);
    false: (m,n: boolean);
  end;

  packedt = packed record
    r:record a,b:integer end;
    i:char;
    j:integer;
    case b: boolean of
    true: (k,l: char);
    false: (m,n: boolean);
  end;

const
  c=t((1,2),'a',4, true, 'b', 'c');
  packedc=packedt((3,2),'z',1, true, 'x', 'y');

var
  v: t;
  packedv: packedt;

begin
  v := c;
  writeln('type t expecting:   1  2  a  4  true b c');
  writeln(v.r.a:3,v.r.b:3,v.i:3,v.j:3,v.b:6, v.k:2, v.l:2);
{
  packedv := packedc;
  writeln('type packedt expecting:   3  2  z  1  true x y');
  writeln(packedv.r.a:3,packedv.r.b:3,packedv.i:3,packedv.j:3,
          packedv.b:6, packedv.k:2, packedv.l:2);
}
end.

