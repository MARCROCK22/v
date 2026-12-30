module value

pub struct Item {
pub:
	q string = 'q'
}

pub struct Box[T] {
pub:
	v T
	l []T
	m map[string]T
	o ?T
	d int = 7
}

pub fn own() string {
	return Item{}.q
}
