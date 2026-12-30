fn code(e IError) int {
	return e.msg().len
}

fn call(panic fn (IError) int) int {
	return panic(error('abc'))
}

fn main() {
	x := call(code)
	assert x == 3
}
