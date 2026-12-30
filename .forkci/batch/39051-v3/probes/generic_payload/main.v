struct Box[T] {
	x T
}

struct Job[T] {
	t thread []T
}

fn twice[T](x T) []T {
	return [x, x]
}

fn start[T](x T) thread []T {
	return spawn twice[T](x)
}

fn wait_for[T](t thread []T) []T {
	return t.wait()
}

fn (j Job[T]) wait() []T {
	return j.t.wait()
}

fn boxes() []Box[int] {
	return [Box[int]{1}]
}

fn start_boxes() thread []Box[int] {
	return spawn boxes()
}

fn main() {
	a := start('a')
	println(a.wait())
	b := start(3)
	println(b.wait())
	println(wait_for(start(4)))
	j := Job[string]{
		t: start('b')
	}
	println(j.wait())
	c := start_boxes()
	println(c.wait()[0].x)
}
