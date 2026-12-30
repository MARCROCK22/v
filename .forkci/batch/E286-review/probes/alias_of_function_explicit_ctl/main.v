type Callback[T] = fn (T) T

struct G[T] {
	a T
	b Callback[T] = unsafe { nil }
}

fn double(x int) int {
	return x * 2
}

fn main() {
	g := G[int]{
		a: 1
		b: double
	}
	println(g.b(3) + g.a)
}
