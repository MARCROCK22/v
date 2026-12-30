pub struct G[T] {
pub mut:
	b map[string]T
}

fn numbers() map[string]int {
	return {
		'a': 3
	}
}

fn main() {
	g := G{
		b: numbers()
	}
	println(g.b['a'])
}
