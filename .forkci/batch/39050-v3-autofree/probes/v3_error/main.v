fn fail[T](x T) ![]T {
	if true {
		return error('no list')
	}
	return [x]
}
fn text() !string {
	return '${fail(1)![..1]}'
}
fn main() {
	println(text() or { err.msg() })
}
