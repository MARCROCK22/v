struct Base[T] {
	t thread []T
}

struct Job[T] {
	Base[T]
	n int
}

fn pair[U](x U) []U {
	return [x, x]
}

fn main() {
	j := Job[int]{
		t: spawn pair(1)
		n: 3
	}
	println(j.t.wait())
}
