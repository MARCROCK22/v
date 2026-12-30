import other
import value { Value }

fn f[T]() int {
	a := [Value{}]
	return a[0].n
}

fn main() {
	_ = other.touch()
	println(f[int]())
}
