import mid
import other
import value

struct Value { n int = 5 }

type Real = bool | string

fn name(r Real) string { return match r { bool { 'bool' } string { 'string' } } }

fn main() {
	other.touch()
	k := mid.Gs[Value]{} println('${k.t.n}${k.v.n}${value.name(k.r)}${k.l[1].n}${k.m[1].n}${k.c}')
}
