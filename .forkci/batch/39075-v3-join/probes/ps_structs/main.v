struct Point {
	x int
}

fn show(mut o ?[]Point) {
	if o != none {
		println(o.str())
	}
}

fn main() {
	mut o := ?[]Point([Point{1}])
	show(mut o)
}
