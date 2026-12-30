struct Missing {
	Error
}

fn find() !bool {
	return Missing{}
}

fn main() {
	x := find() or { err is Missing }
	println(x)
}
