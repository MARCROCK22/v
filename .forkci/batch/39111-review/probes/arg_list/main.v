import mid


fn main() {
	g := mid.G[int]{
		p: mid.Pair[int, []mid.Item]{ a: 1, b: [mid.Item{ id: 6 }] }
	}
	println('${g.p.a} ${g.p.b[0].id}')
}
