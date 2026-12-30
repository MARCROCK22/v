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

struct P {
	a int
	b string
}

fn run[T]() {
	$if T is int {
		f := one[[]T]
		println(f())
	} $else {
		f := one[[]string]
		println(f())
		$for field in P.fields {
			g := one[[]int]
			if g() == '[]int' {
				println('[]' + field.name)
			}
		}
	}
}

fn main() {
	run[int]()
	run[string]()
}
