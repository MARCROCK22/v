pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[T]
}

fn wrap[T](x T) T {
	g := G{
		b: Box[T]{
			v: x
		}
	}
	return g.b.v
}

fn main() {
	println(wrap(3) + wrap('ab').len)
}
