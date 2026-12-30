import mid

struct Item {
	q int
}

fn main() {
	p := mid.mk(1, Item{ q: 4 })
	println(p.b.q + mid.second(p).q)
}
