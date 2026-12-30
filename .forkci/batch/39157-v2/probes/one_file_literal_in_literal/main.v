pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[T]
}

pub struct H[T] {
pub:
	g G[T]
}

fn main() {
	h := H{
		g: G{
			b: Box[int]{
				v: 3
			}
		}
	}
	println(h.g.b.v)
}
