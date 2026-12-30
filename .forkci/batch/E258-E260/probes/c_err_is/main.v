struct Missing {
	Error
}

fn find() !bool {
	return Missing{}
}

const x = find() or { err is Missing }

fn main() {
	println(x)
}
