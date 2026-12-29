import one.value { Real, Value }
import two.value as tv

fn main() {
	x := tv.touch()
	a := Value{}
	b := Real{}
	c := []Value{len: 2}
	println('${x is string}${a.n}${b is int}${c[1].n}')
}
