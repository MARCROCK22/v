struct P {
	x int
}

fn (a P) == (b P) bool {
	return missing_c(a.x, b.x)
}

fn missing_c(a int, b int) bool {
	return a == b
}

struct Q {
	x int
}

fn main() {
	println(Q{1} == Q{2})
}
