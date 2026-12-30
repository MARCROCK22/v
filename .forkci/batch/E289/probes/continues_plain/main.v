@[assert_continues]
fn check(x int, y int) {
	assert x == y
}

fn main() {
	check(1, 2)
	println('done')
}
