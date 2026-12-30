interface Sized {
mut:
	size int
}

struct Box[T] {
mut:
	size  int
	value T
}

fn kind[T](x T) string {
	$if T is Sized {
		return 'sized'
	} $else {
		return 'other'
	}
}

fn main() {
	println(kind(Box[int]{ size: 2 }))
}
