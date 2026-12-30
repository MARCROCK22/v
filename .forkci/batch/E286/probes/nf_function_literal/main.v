pub struct G[T] {
pub mut:
	b fn (T) int = unsafe { nil }
}

fn main() {
	g := G{
		b: fn (x int) int {
			return x * 2
		}
	}
	println(g.b(3))
}
