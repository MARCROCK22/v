import geo

fn get() ?int {
	return 5
}

const x = get()

fn main() {
	if x != none {
		println(x + 1)
	}
	geo.show()
	if geo.x is geo.Square {
		println(geo.x.side)
	}
}
