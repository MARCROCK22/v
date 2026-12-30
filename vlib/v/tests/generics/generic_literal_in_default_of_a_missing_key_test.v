// https://github.com/vlang/v/issues/39055
// The only generic code of this program is in the value that a map gives for a missing key.
// Its default is a generic literal and not a call: a file without `fn main` counts every function
// that a field default names.
struct Box[T] {
	value T
}

struct Item {
	size int = Box{
		value: 4
	}.value
}

fn test_missing_key_of_a_map() {
	items := map[string]Item{}
	assert items['a'].size == 4
}
