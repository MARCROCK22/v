import mid

fn read(b mid.Box[int]) int {
	return b.v
}

fn main() {
	g := mid.G{
		b: read
	}
	println(g.b(mid.Box[int]{ v: 3 }))
}
