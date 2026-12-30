pub struct G[T] {
pub mut:
	b ?map[string]T
}

fn main() {
	b := {
		'a': 3
	}
	g := G{
		b: b
	}
	if m := g.b {
		println(m['a'])
	}
}
