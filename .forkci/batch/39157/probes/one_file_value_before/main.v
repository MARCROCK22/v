pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	v T
	b Box[T]
}

fn main() {
	g := G{
		v: 4
		b: Box[int]{
			v: 3
		}
	}
	println('${typeof(g.v).name} ${g.v + g.b.v}')
}
