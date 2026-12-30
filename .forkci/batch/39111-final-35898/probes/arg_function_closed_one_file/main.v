struct Pair[A, B] {
	a A
	b B
}

struct Item {
	id int
}

struct G {
	p Pair[int, fn (Item) int]
}

fn main() {
	g := G{ p: Pair[int, fn (Item) int]{ a: 1, b: fn (i Item) int { return i.id } } }
	println('${g.p.a} ${g.p.b(Item{ id: 6 })}')
}
