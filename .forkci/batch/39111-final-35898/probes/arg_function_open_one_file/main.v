struct Pair[A, B] {
	a A
	b B
}

struct Item {
	id int
}

struct G[T] {
	p Pair[T, fn (Item) T]
}

fn main() {
	g := G[int]{ p: Pair[int, fn (Item) int]{ a: 1, b: fn (i Item) int { return i.id } } }
	println('${g.p.a} ${g.p.b(Item{ id: 6 })}')
}
