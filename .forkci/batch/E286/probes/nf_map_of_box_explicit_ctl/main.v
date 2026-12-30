pub struct G[T] {
pub mut:
	b map[string]Box[T]
}

pub struct Box[T] {
pub:
	v T
}

fn main() {
	b := {
		'a': Box[int]{
			v: 3
		}
	}
	g := G[int]{
		b: b
	}
	println(g.b['a'].v)
}
