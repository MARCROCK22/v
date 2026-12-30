fn one() int {
	return 1
}

fn two() int {
	return 2
}

fn main() {
	list := [one]
	f := list[0] or { two }
	g := list[1] or { two }
	println(f() + g())
}
