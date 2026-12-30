fn yes() bool {
	return true
}

fn inc(n int) int {
	return n + 1
}

fn dec(n int) int {
	return n - 1
}



fn main() {
	x := if yes() { inc } else { dec }
	println(x(5))
}
