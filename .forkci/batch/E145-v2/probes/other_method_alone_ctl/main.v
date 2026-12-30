struct Shop {}

fn (s Shop) is_none[T](value ?T) bool {
	return value == none
}

fn main() {
	println(Shop{}.is_none[int](none))
}
