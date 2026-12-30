struct Job[T] {
	t thread []T
}

fn pair[U](x U) []U {
	return [x, x]
}

fn main() {
	j := Job[int]{
		t: spawn pair(1)
	}
	println(j.t.wait())
	k := Job[string]{
		t: spawn pair('s')
	}
	println(k.t.wait())
}
