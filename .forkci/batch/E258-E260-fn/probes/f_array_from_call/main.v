fn make() []int {
	println('make')
	return [1, 2]
}

fn main() {
	x := make()[9] or { 7 }
	println(x)
}
