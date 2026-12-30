import value { Real }

fn f[T]() bool {
	a := $zero(Real)
	return a is int
}

fn main() {
	println(f[int]())
}
