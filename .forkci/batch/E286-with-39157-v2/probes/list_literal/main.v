import mid

fn main() {
	g := mid.G{
		b: [mid.Box[int]{ v: 3 }, mid.Box[int]{ v: 4 }]
	}
	println(g.b[1].v + g.b.len)
}
