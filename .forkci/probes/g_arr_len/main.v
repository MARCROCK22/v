import other
import value { Value }

fn f[T]() int {
	a := []Value{len: 2}
	return a[1].n
}

fn main() {
	_ = other.touch()
	println(f[int]())
}
