pub struct G[T] {
pub mut:
	a T
	b map[string]T
}

fn main() {
	b := {
		'a': 3
	}
	g := G{
		a: 1
		b: b
	}
	println(g.a + g.b['a'])
}
