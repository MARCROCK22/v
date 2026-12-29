import mid
import other
import value { Value, Real }

fn main() {
	other.touch()
	a := Value{ ...Value{}, s: 'x' } b := Value{ ...a } d := Value{ ...a, n: 2 } println('${a.n}${b.n}${d.n}')
}
