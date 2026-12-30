pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b map[string]Box[T]
}

fn main() {
	g := G{
		b: {
			'a': Box[int]{
				v: 3
			}
		}
	}
	println(g.b['a'].v)
}
