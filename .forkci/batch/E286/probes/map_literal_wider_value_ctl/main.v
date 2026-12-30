pub struct G[T] {
pub mut:
	a T
	b map[string]T
}

fn main() {
	g := G{
		a: 0
		b: {
			'a': i64(5)
		}
	}
	println(g.b['a'])
}
