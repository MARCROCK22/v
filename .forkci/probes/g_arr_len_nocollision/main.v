import value { Value }

fn f[T]() int {
	a := []Value{len: 2}
	return a[1].n
}

fn main() {
	println(f[int]())
}
