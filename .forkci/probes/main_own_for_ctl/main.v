import mid
import other
import value

struct Value { n int = 5 }

type Real = bool | string

fn name(r Real) string { return match r { bool { 'bool' } string { 'string' } } }

fn main() {
	other.touch()
	println(mid.fields(Value{})) $for f in Value.fields { v := Value{} r := Real{} println('${f.name}${v.n}${name(r)}') }
}
