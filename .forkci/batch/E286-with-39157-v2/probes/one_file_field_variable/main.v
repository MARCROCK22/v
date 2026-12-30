pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[T]
}

fn main() {
	b := Box[string]{
		v: 'x'
	}
	g := G{
		b: b
	}
	println(g.b.v + '!')
}
