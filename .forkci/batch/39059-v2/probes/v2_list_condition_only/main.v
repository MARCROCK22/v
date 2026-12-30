fn kind[T](list ...T) string {
	$if list is []T {
		return 'list of ${T.name}'
	} $else {
		$compile_error('not a list')
	}
	return ''
}

fn main() {
	println(kind(1, 2, 3))
	println(kind('a'))
	println(kind([1]))
}
