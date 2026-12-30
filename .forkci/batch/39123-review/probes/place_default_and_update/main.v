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

struct Keep {
	f fn () string = one[[]bool]
	g fn () string = one[map[int]int]
}

fn main() {
	k := Keep{}
	j := Keep{
		...k
		g: one[[]string]
	}
	println(j.f() + j.g())
}
