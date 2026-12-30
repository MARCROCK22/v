import mid

fn read(g mid.G[int]) int {
	return g.b.v
}

fn main() {
	println(read(mid.G{ b: mid.Box[int]{ v: 3 } }))
}
