fn first() int {
	println('first')
	return 1
}

fn second() int {
	println('second')
	return 2
}

fn main() {
	println(first() == second())
}
