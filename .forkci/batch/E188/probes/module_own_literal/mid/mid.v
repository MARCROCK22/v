module mid

pub struct Box[T] {
pub:
	k int = 9
	v T
}

pub struct Hold[T] {
pub:
	list []Box[T]
}

pub fn wrap[T](v T) Box[T] {
	return Box[T]{ v: v }
}

pub fn hold[T](v T) Hold[T] {
	return Hold[T]{ list: [Box[T]{ v: v }] }
}
