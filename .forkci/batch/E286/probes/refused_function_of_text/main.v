pub struct G[T] {
pub mut:
	a T
	b fn (T) int = unsafe { nil }
}

fn size(s string) int {
	return s.len
}

fn main() {
	g := G{
		a: 1
		b: size
	}
	println(g.a)
}
