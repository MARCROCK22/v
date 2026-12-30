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

fn pick(ok bool) ?fn () string {
	if ok {
		return one[[]int]
	}
	return none
}

fn main() {
	f := pick(true) or { one[[]string] }
	println(f())
	g := pick(false) or { one[[]string] }
	println(g())
}
