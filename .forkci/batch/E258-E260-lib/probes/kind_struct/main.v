struct Point {
	x int
	y int
}

const table = {
	'k': Point{3, 4}
}
const x = table['k'].y
const found = if yes() { table['k'].y } else { table['k'].y }

fn yes() bool {
	return true
}

fn main() {
	println(x)
	println(found)
}
