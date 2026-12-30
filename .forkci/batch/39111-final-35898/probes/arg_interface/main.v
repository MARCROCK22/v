import mid


fn main() {
	g := mid.G[int]{
		p: mid.Pair[int, mid.Get]{ a: 1, b: mid.Get(mid.Item{ id: 6 }) }
	}
	println('${g.p.a} ${g.p.b.get()}')
}
