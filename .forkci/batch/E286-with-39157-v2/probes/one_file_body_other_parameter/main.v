pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[T]
}

fn wrap[U](x U) U {
	g := G{
		b: Box[U]{
			v: x
		}
	}
	return g.b.v
}

fn main() {
	println(wrap(3) + wrap('ab').len)
}
