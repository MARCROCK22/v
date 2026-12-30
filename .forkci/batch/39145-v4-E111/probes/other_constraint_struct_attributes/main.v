struct Point {
	x int
}

struct Line {
	start Point
}

fn show[T Point | Line](x T) {
	$for item in T.attributes {
		println(item.name)
	}
	println(x)
}

fn main() {
	println(Line{})
	show(Point{})
}
