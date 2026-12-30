struct Point {
	x int
}

struct Line {
	start Point
}

fn show[T []int | []string](x T) {
	$for item in T.methods {
		println(item.name)
	}
	println(x)
}

fn main() {
	println(Line{})
	show([1])
}
