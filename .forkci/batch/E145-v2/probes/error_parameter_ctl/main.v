fn describe[T](name T, err IError) string {
	return '${name} ${err is none}'
}

fn main() {
	println(describe[string]('a', error('b')))
	println(describe[string]('a', none))
}
