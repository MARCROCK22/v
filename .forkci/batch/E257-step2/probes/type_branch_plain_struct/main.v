interface Sized {
mut:
	size int
}

struct Plain {
mut:
	size int
}

fn kind[T](x T) string {
	$if T is Sized {
		return 'sized'
	} $else {
		return 'other'
	}
}

fn main() {
	println(kind(Plain{ size: 2 }))
}
