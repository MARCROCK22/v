import mid


fn main() {
	g := mid.G[int]{
		p: mid.Pair[int, mid.Any]{ a: 1, b: mid.Any(6) }
	}
	println('${g.p.a} ${g.p.b as int}')
}
