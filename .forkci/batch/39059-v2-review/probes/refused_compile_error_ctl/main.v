struct Receiver {
	n int = 7
}

fn (r Receiver) son[T](list ...T) int {
	$if T !is int {
		$compile_error('ints only')
	}
	return list.len
}

fn main() {
	r := Receiver{}
	println(r.son[string]('a', 'b'))
}
