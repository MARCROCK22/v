pub struct G[T] {
pub mut:
	b ?map[string]Box[T]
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
	g := G{
		b: b
	}
	if m := g.b {
		println(m['a'].v)
	}
}
