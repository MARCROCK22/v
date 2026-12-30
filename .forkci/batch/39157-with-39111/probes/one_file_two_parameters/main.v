pub struct Box[T] {
pub:
	v T
}

pub struct G[A, B] {
pub mut:
	a Box[A]
	b Box[B]
}

fn main() {
	g := G{
		a: Box[int]{
			v: 3
		}
		b: Box[string]{
			v: 'x'
		}
	}
	println('${g.a.v} ${g.b.v}')
}
