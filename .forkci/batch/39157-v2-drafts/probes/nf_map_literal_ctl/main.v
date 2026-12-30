pub struct G[T] {
pub mut:
	b map[string]T
}

fn main() {
	g := G{
		b: {
			'a': 3
		}
	}
	println(g.b['a'])
}
