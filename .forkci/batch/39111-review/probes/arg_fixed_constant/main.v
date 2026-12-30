import mid


fn main() {
	g := mid.G[int]{
		p: mid.Pair[int, [2]int]{ a: 1, b: [5, 6]! }
	}
	println('${g.p.a} ${g.p.b[1]}')
}
