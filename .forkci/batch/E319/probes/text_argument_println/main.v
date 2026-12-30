fn size(s string) int {
	return s.len
}

fn call(println fn (string) int) int {
	return println('abc')
}

fn main() {
	x := call(size)
	assert x == 3
}
