struct G[T] {
	a T
	b map[T]string
}

fn other() map[string]string {
	return {
		'a': 'x'
	}
}

fn main() {
	g := G[int]{
		a: 1
		b: other()
	}
	println(g.a)
}
