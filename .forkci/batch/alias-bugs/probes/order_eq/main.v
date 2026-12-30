fn first() string {
	println('first')
	return 'a'
}

fn second() string {
	println('second')
	return 'b'
}

fn main() {
	println(first() == second())
}
