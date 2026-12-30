struct Job[T] {
	t thread T
}

fn same[T](x T) T {
	return x
}

fn run[T](x T) {
	j := Job[T]{
		t: spawn same(x)
	}
	println(j.t.wait())
}

fn main() {
	run(1)
	run('s')
}
