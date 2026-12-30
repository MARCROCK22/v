fn one() int {
	return 1
}

fn two() int {
	return 2
}

fn pick() ?fn () int {
	return none
}

fn main() {
	x := pick() or { two }
	println(x())
}
