import mid


fn main() {
	g := mid.G[int]{
		p: mid.Pair[int, fn (int) int]{ a: 1, b: fn (n int) int {
			return n * 2
		} }
	}
	println('${g.p.a} ${g.p.b(3)}')
}
