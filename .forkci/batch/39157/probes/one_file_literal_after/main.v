pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[T]
	v T
}

fn main() {
	g := G{
		b: Box[i64]{
			v: 3
		}
		v: 4
	}
	println('${typeof(g.v).name} ${g.v + g.b.v}')
}
