struct Point {
	x int
}

const point = Point{}

fn show(x int) {
	$if flag_that_nobody_sets ? {
	$for item in Settings.fields {
		println(item.name)
	}
	}
	println(x)
}

fn main() {
	show(1)
}
