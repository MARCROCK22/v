struct Vec {
	x int
	y int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x, a.y + b.y}
}

type Meters = int

fn (a Meters) + (b Meters) Meters {
	return Meters(int(a) + int(b) + 100)
}

fn main() {
	mut p := Meters(1)
	p += Meters(2)
	println(int(p))
	mut o := ?Meters(Meters(1))
	if o != none {
		o += Meters(2)
		println(int(o))
	}
}
