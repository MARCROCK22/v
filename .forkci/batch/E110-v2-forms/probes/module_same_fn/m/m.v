module m

fn first() int {
	return 50
}

pub fn own() int {
	return first()
}

pub fn make[T]() T {
	return T{}
}
