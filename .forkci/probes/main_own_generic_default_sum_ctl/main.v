import mid
import other
import value

struct Value { n int = 5 }

type Real = bool | string

fn name(r Real) string { return match r { bool { 'bool' } string { 'string' } } }

fn main() {
	other.touch()
	k := mid.Gs[Real]{ l: [] } println('${name(k.t)}${k.v.n}${value.name(k.r)}')
}
