fn size(s string) int {
	return s.len
}

fn call(panic fn (string) int) int {
	return panic('abc')
}

fn main() {
	x := call(size)
	assert x == 3
}
