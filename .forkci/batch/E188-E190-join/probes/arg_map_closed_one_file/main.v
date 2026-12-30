struct Pair[A, B] {
	a A
	b B
}

enum Mode {
	off
	on = 4
}

struct G {
	p Pair[int, map[Mode]int]
}

fn main() {
	g := G{ p: Pair[int, map[Mode]int]{ a: 1, b: { Mode.on: 6 } } }
	println('${g.p.a} ${g.p.b[Mode.on]}')
}
