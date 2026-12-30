fn twice[T](x T) []T {
	return [x, x]
}

fn start[T](x T) thread []T {
	return spawn twice[T](x)
}

fn wait_for[T](t thread []T) []T {
	return t.wait()
}

struct Job[T] {
	t thread []T
}

fn (j Job[T]) wait() []T {
	return j.t.wait()
}

fn main() {
	a := start('a')
	println(a.wait())
	b := start(3)
	println(b.wait())
	println(wait_for(start(4)))
	println(wait_for[string](start('c')))
	println(wait_for(spawn twice[int](5)))
	j := Job[string]{
		t: start('b')
	}
	println(j.wait())
}
