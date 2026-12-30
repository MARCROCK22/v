struct Job[T] {
	t thread []T
}

fn same[U](x U) U {
	return x
}

fn pair[U](x U) []U {
	return [x, x]
}

fn main() {
	j := Job[int]{
		t: spawn pair(1)
	}
	println(j.t.wait())
}
