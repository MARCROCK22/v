fn make() []int {
	println('make')
	return [1, 2]
}

const x = make()[9] or { 7 }

fn main() {
	println(x)
}
