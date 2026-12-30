struct Pair[A, B] {
	a A
	b B
}

enum Mode {
	off
	on = 4
}

struct G[T] {
	p Pair[T, map[Mode]T]
}

fn main() {
	g := G[int]{ p: Pair[int, map[Mode]int]{ a: 1, b: { Mode.on: 6 } } }
	println('${g.p.a} ${g.p.b[Mode.on]}')
}
