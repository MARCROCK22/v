fn code(e IError) int {
	return e.msg().len
}

fn call(println fn (IError) int) int {
	return println(error('abc'))
}

fn main() {
	x := call(code)
	assert x == 3
}
