module boxes

pub struct Item {
	n int
}

pub fn name_of[A]() string {
	return A.name
}

pub fn inside() string {
	f := name_of[[]Item]
	return f()
}
