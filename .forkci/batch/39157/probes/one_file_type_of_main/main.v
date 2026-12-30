pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[T]
}

struct Item {
	name string
}

fn main() {
	g := G{
		b: Box[Item]{
			v: Item{'x'}
		}
	}
	println(g.b.v.name)
}
