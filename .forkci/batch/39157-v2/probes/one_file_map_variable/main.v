pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b map[string]Box[T]
}

fn main() {
	b := {
		'a': Box[int]{
			v: 3
		}
	}
	g := G{
		b: b
	}
	println(g.b['a'].v)
}
