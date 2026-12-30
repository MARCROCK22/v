struct Point {
	x int
}

const point = Point{}

fn show[T](x T) {
	$if T is string {
		$for item in Settings.fields {
			println(item.name)
		}
	}
	println(x)
}

fn main() {
	show('s')
	println(point)
}
