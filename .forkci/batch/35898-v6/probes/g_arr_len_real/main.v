import other
import value { Real }

fn f[T]() bool {
	a := []Real{len: 2}
	return a[1] is int
}

fn main() {
	_ = other.touch()
	println(f[int]())
}
