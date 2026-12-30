import mid


fn main() {
	g := mid.G[int]{
		p: mid.Pair[int, mid.Id]{ a: 1, b: mid.Id(6) }
	}
	println('${g.p.a} ${g.p.b}')
}
