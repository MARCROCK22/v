pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[T]
}

fn main() {
	f := fn () int {
		g := G{
			b: Box[int]{
				v: 3
			}
		}
		return g.b.v
	}
	println(f())
}
