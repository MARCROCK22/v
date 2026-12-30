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
	defer {
		f := one[[]int]
		println(f())
	}
	for i in 0 .. 2 {
		g := one[[]string]
		println('${i} ${g()}')
	}
	unsafe {
		h := one[[]u8]
		println(h())
	}
}
