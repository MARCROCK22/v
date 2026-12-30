struct G[T] {
	a T
	b fn (T) T = unsafe { nil }
}

fn text(x int) string {
	return x.str()
}

fn main() {
	g := G[int]{
		a: 1
		b: text
	}
	println(g.a)
}
