struct Version {
	number int
	build  int
}

fn (a Version) == (b Version) bool {
	return a.number == b.number
}

fn opt_bool() ?bool {
	return none
}

const x = opt_bool() or { Version{1, 0} in [Version{1, 5}] }

fn main() {
	println(x)
}
