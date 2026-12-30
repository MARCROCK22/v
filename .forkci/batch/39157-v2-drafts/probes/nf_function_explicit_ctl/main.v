pub struct G[T] {
pub mut:
	b fn (T) int = unsafe { nil }
}

fn twice(x int) int {
	return x * 2
}

fn main() {
	g := G[int]{
		b: twice
	}
	println(g.b(3))
}
