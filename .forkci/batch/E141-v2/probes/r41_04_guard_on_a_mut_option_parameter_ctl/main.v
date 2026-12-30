struct Point {
	x int
	y int
}

fn show(mut number ?int) {
	for name in ['x', 'y'] {
		if value := number {
			next := value + 1
			println('${name} ${next}')
		}
	}
}

fn main() {
	mut number := ?int(4)
	show(mut number)
}
