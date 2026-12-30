struct Point {
	x int
}

const point = Point{}

struct Job {}

fn (j Job) show[T](x T) {
	$for item in Settings.fields {
		println(item.name)
	}
	println(x)
}

fn main() {
	Job{}.show(1)
}
