pub struct G[T] {
pub mut:
	a T
	b map[string]T
}

fn main() {
	b := {
		'a': 'x'
	}
	g := G{
		a: 1
		b: b
	}
	println(g.a)
}
