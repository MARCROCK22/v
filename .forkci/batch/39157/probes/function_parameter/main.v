import mid

fn main() {
	g := mid.G{
		b: fn (b mid.Box[int]) int {
			return b.v
		}
	}
	println(g.b(mid.Box[int]{ v: 3 }))
}
