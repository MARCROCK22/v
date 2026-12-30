interface Sink[T] {
	put(x T) string
}

struct G[T] {
	a T
	b Sink[T]
}

struct Out {}

fn (o Out) put(x int) string {
	return 'got ${x}'
}

fn main() {
	g := G[int]{
		a: 1
		b: Out{}
	}
	println(g.b.put(g.a))
}
