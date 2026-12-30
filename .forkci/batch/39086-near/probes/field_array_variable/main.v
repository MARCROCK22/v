struct Job[T] {
	t thread []T
}

fn pair[T](x T) []T {
	return [x, x]
}

fn run[T](x T) {
	j := Job[T]{
		t: spawn pair(x)
	}
	r := j.t.wait()
	println(r)
}

fn main() {
	run(1)
	run('s')
}
