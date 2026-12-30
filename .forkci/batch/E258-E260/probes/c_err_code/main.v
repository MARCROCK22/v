fn code() !int {
	return error_with_code('no', 42)
}

const x = code() or { err.code() }

fn main() {
	println(x)
}
