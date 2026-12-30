struct Receiver {
	n int = 7
}

fn (r Receiver) son[T](list ...T) int {
	$if T is string {
		$compile_warn('text is slow')
	}
	return list.len
}

fn main() {
	r := Receiver{}
	println(r.son('a'))
}
