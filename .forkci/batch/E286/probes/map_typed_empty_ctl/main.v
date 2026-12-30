pub struct G[T] {
pub mut:
	b map[string]T
}

fn main() {
	mut g := G{
		b: map[string]int{}
	}
	g.b['a'] = 3
	println(g.b['a'])
}
