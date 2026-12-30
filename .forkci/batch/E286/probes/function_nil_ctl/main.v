pub struct G[T] {
pub mut:
	a T
	b fn (T) int = unsafe { nil }
}

fn main() {
	g := G{
		a: 1
		b: unsafe { nil }
	}
	println(g.b == unsafe { nil })
}
