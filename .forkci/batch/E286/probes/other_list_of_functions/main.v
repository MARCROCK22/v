pub struct G[T] {
pub mut:
	b []fn (T) T
}

fn twice(x int) int {
	return x * 2
}

fn main() {
	g := G{
		b: [twice]
	}
	println(g.b[0](3))
}
