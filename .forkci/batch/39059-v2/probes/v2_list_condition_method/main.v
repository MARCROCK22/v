struct Receiver {
	n int = 7
}

fn (r Receiver) kind[T](list ...T) string {
	$if list is []T {
		return 'list of ${T.name}'
	} $else {
		$compile_error('not a list')
	}
	return ''
}

fn main() {
	r := Receiver{}
	println(r.kind(1, 2, 3))
	println(r.kind([1]))
}
