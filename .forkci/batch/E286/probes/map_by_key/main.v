pub struct G[T] {
pub mut:
	b map[T]string
}

fn main() {
	b := {
		3: 'x'
	}
	g := G{
		b: b
	}
	println(g.b[3])
}
