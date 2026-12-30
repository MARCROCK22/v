import mid

struct Item {
	q int
}

fn main() {
	g := mid.G[int]{
		p: mid.Pair[int, mid.Item]{ a: 1, b: mid.Item{ id: 6 } }
	}
	println('${g.p.a} ${g.p.b.id + Item{ q: 1 }.q}')
}
