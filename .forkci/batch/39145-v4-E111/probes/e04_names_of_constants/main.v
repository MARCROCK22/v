import config { Limits }

struct Point {
	x int
}

const point = Limits{}
const limits = 3
const settings = 4

fn show[T](value T, limits Limits) {
	point_field := Point{}
	$for item in limits.fields {
		println(item.name)
	}
	$for item in Limits.fields {
		println(item.name)
	}
	$for item in point_field.fields {
		println(item.name)
	}
	$for item in Point.fields {
		println(item.name)
	}
	mut settings := Point{}
	$for item in settings.fields {
		println(item.name)
	}
	settings = Point{
		x: 2
	}
	println(value)
	println(settings.x)
}

fn main() {
	show(1, Limits{})
	println(point.low + limits + settings)
}
