fn code() !int {
	return error_with_code('no', 42)
}

fn main() {
	x := code() or { err.code() }
	println(x)
}
