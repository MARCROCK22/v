struct Counter {
mut:
	i int
}

fn (mut c Counter) next() ?int {
	if c.i == 0 {
		return none
	}
	c.i--
	return c.i
}

struct Holder {
	n int
}

fn (a Holder) == (b Holder) bool {
	mut sum := 0
	for x in Counter{a.n} {
		sum += x
	}
	return sum == b.n
}

fn main() {
	println(Holder{3} in [Holder{3}])
}
