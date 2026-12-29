import other
import value { Value }

fn f[T]() int {
	a := $zero(Value)
	return a.n
}

fn main() {
	_ = other.touch()
	println(f[int]())
}
