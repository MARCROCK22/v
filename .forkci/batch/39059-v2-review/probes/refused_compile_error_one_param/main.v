struct Receiver {
	n int = 7
}

fn (r Receiver) son[T](a T, b T) int {
	$if T !is int {
		$compile_error('ints only')
	}
	return 2
}

fn main() {
	r := Receiver{}
	println(r.son('a', 'b'))
}
