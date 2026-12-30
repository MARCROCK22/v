pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b []Box[T]
}

fn main() {
	g := G{
		b: [Box[int]{ v: 3 }, Box[int]{ v: 4 }]
	}
	println(g.b[1].v + g.b.len)
}
