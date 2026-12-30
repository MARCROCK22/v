struct Job[T] {
	t thread []T
}

fn pair[U](x U) []U {
	return [x, x]
}

fn main() {
	j := Job[f64]{
		t: spawn pair(1.5)
	}
	println(j.t.wait().len)
}
