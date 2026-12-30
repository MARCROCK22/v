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

fn main() {
	echo := fn [T](x T) T {
		return x
	}
	f := echo[[]int]
	println(f([3]))
}
