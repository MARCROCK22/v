fn describe[T](name T, err IError) string {
	return '${name} ${err is none}'
}

fn main() {
	println(describe('a', error('b')))
	println(describe('a', none))
}
