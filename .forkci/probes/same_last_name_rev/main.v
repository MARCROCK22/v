import one.value as tv
import two.value { Real, Value }

fn main() {
	x := tv.touch()
	a := Value{}
	b := Real{}
	c := []Value{len: 2}
	println('${x is string}${a.n}${b is int}${c[1].n}')
}
