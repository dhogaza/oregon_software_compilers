type

  esdtype = (esdsupport, esdexternal, esdentry, esdload, esdglobal,
	     esddiag, esdcodestart, esdcodesize,
             esdcommon, esdbegin, esduse, esddefine, esdshrvar);

  addressrange = 0..16#FFFFFFFF;

  esdtabentry =
    packed record
      case esdkind: esdtype of
        esdglobal, esdcommon, esdbegin: (glbsize: addressrange);
        esddiag, esdcodestart, esdcodesize: ();
    end;

  ptr = ^integer;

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
    p:ptr;
    j:integer;
    case b: boolean of
    true: (k,l: char);
    false: (m,n: boolean);
  end;

const
  c=t((1,2),'a',4,true, 'b', 'c');
  packedc=packedt((3,2),'z',nil,-1,true, 'x', 'y');
  const esdc=esdtabentry(esdglobal, 12345);

var
  v: t;
  packedv, packedv1: packedt;
  esdv: esdtabentry;

begin
  v := c;
  writeln('type t expecting:   1  2  a  4  true b c');
  writeln('got: ', v.r.a:3,v.r.b:3,v.i:3,v.j:3,v.b:6, v.k:2, v.l:2);
  packedv := packedc;
  writeln('type packedt expecting:   3  2  z  true -1  true x y');
  writeln('got: ', packedv.r.a:3,packedv.r.b:3,packedv.i:3,packedv.p=nil,packedv.j:3,
          packedv.b:6, packedv.k:2, packedv.l:2);
  esdv := esdc;
  writeln('type esdtabentry expecting:  true 12345');
  writeln('got: ', esdv.esdkind = esdglobal, esdv.glbsize:6);
end.
