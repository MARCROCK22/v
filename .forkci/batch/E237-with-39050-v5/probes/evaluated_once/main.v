fn same[T](x T) T {
	return x
}

fn maybe[T](x T) ?T {
	return x
}

fn up(s string) string {
	return s.to_upper()
}

struct Counter {
mut:
	n int
}

fn (mut c Counter) all() []fn (string) string {
	c.n++
	return [up]
}

fn main() {
	mut c := Counter{}
	println(same(c.all())[0]('x'))
	println(c.n)
}
