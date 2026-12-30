import mid


fn main() {
	g := mid.G[int]{
		p: mid.Pair[int, map[string]mid.Item]{ a: 1, b: {
			'a': mid.Item{ id: 6 }
		} }
	}
	println('${g.p.a} ${g.p.b['a'].id}')
}
