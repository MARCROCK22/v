import mid


fn main() {
	g := mid.G[int]{
		p: mid.Pair[int, string]{ a: 1, b: 'x' }
	}
	println('${g.p.a} ${g.p.b}')
}
