struct Point {
mut:
	x int
}

fn px(o ?Point) int {
	p := o or { return -1 }
	return p.x
}

fn change(mut o ?Point) {
	o = Point{
		x: 40
	}
}

fn add(mut o ?Point, by int) int {
	if o != none {
		o.x += by
		return o.x
	}
	return -1
}

__global glob ?Point

fn main() {
	glob = Point{1}
	if glob != none {
		change(mut glob)
	}
	println(px(glob))
}
