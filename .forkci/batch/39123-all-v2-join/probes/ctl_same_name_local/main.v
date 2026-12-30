fn kind[A, B]() string {
	return '${A.name} ${B.name}'
}

fn one[A]() string {
	return A.name
}

fn call(f fn () string) string {
	return f()
}

fn main() {
	if true {
		one := {
			[2]int{}: 5
		}
		println(one[[2]int{}])
	}
	f := one[[2]int]
	println(f())
}
