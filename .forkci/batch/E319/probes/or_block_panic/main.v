fn twice(n int) int {
	return n * 2
}

fn maybe(n int) ?int {
	return if n > 0 { n } else { none }
}

fn call(panic fn (int) int) int {
	return maybe(-1) or { panic(4) }
}

fn main() {
	x := call(twice)
	assert x == 8
}
