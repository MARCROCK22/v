struct Receiver {
	n int = 7
}

fn (r Receiver) son[T](list ...T) string {
	$if T is string {
		return 'text'
	} $else $if T is int {
		return 'int'
	} $else {
		$compile_error('only text and int')
	}
	return ''
}

fn main() {
	r := Receiver{}
	println(r.son('a'))
	println(r.son(1, 2))
}
