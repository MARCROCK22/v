fn one[A]() string {
	return A.name
}

fn two[A, B]() string {
	return '${A.name} ${B.name}'
}

fn last[A](a A) A {
	return a
}

fn call(f fn () string) string {
	return f()
}

fn run[T](x T) {
	if true {
		one := [x]
		println(one.len)
	}
	f := one[[]T]
	println(f())
}

fn main() {
	run(1.5)
	run('s')
}
