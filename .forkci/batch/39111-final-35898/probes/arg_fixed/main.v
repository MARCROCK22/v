import mid


fn main() {
	g := mid.G[int]{
		p: mid.Pair[int, [2]mid.Item]{ a: 1, b: [mid.Item{ id: 6 }, mid.Item{ id: 6 }]! }
	}
	println('${g.p.a} ${g.p.b[1].id}')
}
