@[heap]
struct Cnt {
mut:
	n int
}

fn (mut c Cnt) add() &Cnt {
	c.n++
	return dump(c)
}

fn main() {
	mut c := &Cnt{}
	println(c.add().n)
	println(c.n)
}
