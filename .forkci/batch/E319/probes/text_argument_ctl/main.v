fn size(s string) int {
	return s.len
}

fn call(act fn (string) int) int {
	return act('abc')
}

fn main() {
	x := call(size)
	assert x == 3
}
