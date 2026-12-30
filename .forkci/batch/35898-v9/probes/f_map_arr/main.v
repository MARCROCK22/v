import other
import value { Value }

fn main() {
	_ = other.touch()
	a := [1, 2].map([]Value{len: it})
	println(a[1][1].n)
}
