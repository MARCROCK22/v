pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[T]
}

fn main() {
	g := G{
		b: Box[int]{
			v: 3
		}
	}
	h := G{
		b: Box[string]{
			v: 'x'
		}
	}
	println('${g.b.v} ${h.b.v}')
}
