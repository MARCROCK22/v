struct Point {
	x int
	y int
}

fn show(mut number ?int) {
	$for field in Point.fields {
		if value := number {
			next := value + 1
			println('${field.name} ${next}')
		}
	}
}

fn main() {
	mut number := ?int(4)
	show(mut number)
}
