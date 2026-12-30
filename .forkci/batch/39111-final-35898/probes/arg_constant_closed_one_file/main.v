struct Pair[A, B] {
	a A
	b B
}

const size = 2

struct G {
	p Pair[int, [size]int]
}

fn main() {
	g := G{ p: Pair[int, [2]int]{ a: 1, b: [5, 6]! } }
	println('${g.p.a} ${g.p.b[1]}')
}
