struct Point {
	x int
}

struct Line {
	start Point
}

fn show[T map[string]int | map[int]int](x T) {
	$for item in T.methods {
		println(item.name)
	}
	println(x)
}

fn main() {
	println(Line{})
	show({'a': 1})
}
