pub struct G[T] {
pub mut:
	b map[string][]T
}

fn main() {
	b := {
		'a': [3]
	}
	g := G{
		b: b
	}
	println(g.b['a'][0])
}
