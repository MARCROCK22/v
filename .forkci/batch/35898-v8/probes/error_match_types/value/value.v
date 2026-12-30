module value

pub type Value = int | string

pub struct Box[T] {
pub mut:
	v T
	n int = 4
}

pub type Error = int | string

pub fn name(r Value) string {
	return match r {
		int { 'vint' }
		string { 'vstring' }
	}
}

pub fn ename(r Error) string {
	return match r {
		int { 'eint' }
		string { 'estring' }
	}
}
