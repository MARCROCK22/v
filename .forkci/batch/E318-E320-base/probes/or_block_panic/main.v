const panic = add

fn add(n int) int {
	return n + 1000
}

fn maybe(n int) ?int {
	return if n > 0 { n } else { none }
}

fn main() {
	x := maybe(-1) or { panic(1) }
	assert x == 1001
}
