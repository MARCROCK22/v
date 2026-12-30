fn id[T](x T) T {
	return x
}

fn run[T](x T) {
	if true {
		f := [x]
		println(f)
	}
	f, n := fn [x] [T]() T {
		return x
	}, 2
	println(f() == x)
	z := id(n)
	println(z)
}

fn main() {
	run(1)
	run('s')
}
