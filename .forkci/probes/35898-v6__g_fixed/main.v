import other
import value { Value }

fn f[T]() int {
	a := [2]Value{}
	return a[1].n
}

fn main() {
	_ = other.touch()
	println(f[int]())
}
