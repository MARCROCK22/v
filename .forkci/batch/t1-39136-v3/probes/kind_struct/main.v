import ids

struct Place {
	y int
}

type Id = Place

fn (i Id) str() string {
	return 'place ${i.y}'
}

fn main() {
	ids.show()
	println(Id{
		y: 4
	})
}
