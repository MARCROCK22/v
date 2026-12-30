import mid


fn main() {
	g := mid.G[int]{
		p: mid.Pair[int, fn (mid.Item) int]{ a: 1, b: fn (i mid.Item) int {
			return i.id
		} }
	}
	println('${g.p.a} ${g.p.b(mid.Item{ id: 6 })}')
}
