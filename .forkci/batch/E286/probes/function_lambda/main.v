pub struct G[T] {
pub mut:
	a T
	b fn (T) T = unsafe { nil }
}

fn main() {
	g := G{
		a: 1
		b: |x| x * 2
	}
	println(g.b(3))
}
