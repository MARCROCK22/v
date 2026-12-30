@[assert_continues]
fn check[T](x T, y T) {
	assert x == y
}

fn main() {
	check(1, 2)
	println('done')
}
