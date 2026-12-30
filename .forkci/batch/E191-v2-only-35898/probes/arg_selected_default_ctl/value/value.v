module value

pub struct Thing {
pub:
	q string = 'q'
}

pub struct Box[T] {
pub:
	v T
	l []T
	m map[string]T
	o ?T
	d []T = []T{len: 1}
}

pub fn own() string {
	return Thing{}.q
}
