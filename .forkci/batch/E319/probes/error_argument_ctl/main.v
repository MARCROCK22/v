fn code(e IError) int {
	return e.msg().len
}

fn call(act fn (IError) int) int {
	return act(error('abc'))
}

fn main() {
	x := call(code)
	assert x == 3
}
