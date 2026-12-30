import mid


fn main() {
	g := mid.G[int]{
		p: mid.Pair[int, map[mid.Mode]int]{ a: 1, b: {
			mid.Mode.on: 6
		} }
	}
	println('${g.p.a} ${g.p.b[mid.Mode.on]}')
}
