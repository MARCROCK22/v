fn done() ? {
	println('done')
}

fn is_some[T](value ?T, other T) bool {
	return value != none
}

fn main() {
	done()
	println(is_some(3, 4))
}
