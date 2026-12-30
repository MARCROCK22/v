fn same[T](x T) T {
	return x
}

struct G {
	a int
	b fn (int) int = unsafe { nil }
}

fn main() {
	g := G{
		a: 1
		b: same
	}
	println(g.b(3) + g.a)
}
