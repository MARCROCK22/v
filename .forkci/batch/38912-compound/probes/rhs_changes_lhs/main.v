struct Box {
mut:
	n ?int
}

fn (mut b Box) next() int {
	b.n = 10
	return 1
}

fn main() {
	mut c := 3
	mut b := Box{
		n: 3
	}
	if b.n != none {
		b.n += b.next()
	}
	c += 1
	println(b.n or { -1 })
	println(c)
}
