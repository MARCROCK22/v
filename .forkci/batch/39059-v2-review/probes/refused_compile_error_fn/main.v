fn son[T](list ...T) int {
	$if T !is int {
		$compile_error('ints only')
	}
	return list.len
}

fn main() {
	println(son('a', 'b'))
}
