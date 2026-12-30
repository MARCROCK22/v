fn same[T](x T) T {
	return x
}

struct G[T] {
	a T
	b fn (T) T = unsafe { nil }
}

fn main() {
	g := G[int]{
		a: 1
		b: same
	}
	println(g.b(3) + g.a)
}
