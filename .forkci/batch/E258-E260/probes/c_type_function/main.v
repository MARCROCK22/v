fn one() int {
	return 1
}

fn two() int {
	return 2
}

fn pick() ?fn () int {
	return none
}

const x = pick() or { two }

fn main() {
	println(x())
}
