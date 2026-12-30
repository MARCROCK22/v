struct Empty {}

fn kind[T](value T) string {
	return $if T is Empty {
		'empty'
	} $else {
		'other'
	}
}

fn main() {
	println(kind(Empty{}))
	println(kind(3))
}
