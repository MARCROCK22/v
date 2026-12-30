pub struct Base[T] {
pub mut:
	b map[string]T
}

pub struct G[T] {
	Base[T]
pub mut:
	a T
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
