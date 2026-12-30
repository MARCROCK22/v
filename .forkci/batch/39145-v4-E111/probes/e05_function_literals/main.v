struct Point {
	x int
}

fn show[T](value T) {
	read := fn [value] [T]() {
		$for item in T.fields {
			println('literal ${item.name}')
		}
		println(value)
	}
	read()
	plain := fn [value] [T]() {
		$for item in Point.fields {
			println('type ${item.name}')
		}
		println(value)
	}
	plain()
}

fn main() {
	show(Point{})
}
