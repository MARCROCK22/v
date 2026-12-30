fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (v V) str() string {
	return show(v.n)
}

struct A {
	v V
}

struct B {
	a []A
}

fn main() {
	println(B{[A{V{1}}]}.str().contains('show 1'))
}
