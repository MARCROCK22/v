pub struct G[T] {
pub mut:
	b []T
}

fn main() {
	b := [3]
	g := G{
		b: b
	}
	println(g.b[0])
}
