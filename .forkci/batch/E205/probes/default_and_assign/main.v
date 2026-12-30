struct Job[T] {
mut:
	t thread []T
}

fn pair[U](x U) []U {
	return [x, x]
}

fn main() {
	mut j := Job[int]{
		t: spawn pair(1)
	}
	println(j.t.wait())
	j.t = spawn pair(2)
	r := j.t.wait()
	println(r)
}
