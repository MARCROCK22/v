module value

pub type Value = int | string

pub fn name(r Value) string {
	return match r {
		int { 'vint' }
		string { 'vstring' }
	}
}

pub struct Item {
pub:
	n int = 7
}

pub type Id = int

pub fn (i Id) str() string {
	return 'id${int(i)}'
}

pub enum Color {
	red = 3
	blue
}

pub struct Box[T] {
pub:
	v T
	k int = 9
}

pub type Error = int | string

pub fn ename(e Error) string {
	return match e {
		int { 'eint' }
		string { 'estring' }
	}
}
