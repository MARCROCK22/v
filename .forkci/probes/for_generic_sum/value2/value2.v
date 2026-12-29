module value2

pub struct Value {
pub mut:
	n int = 8
}

pub type Real = bool | string

pub struct Box[T] {
pub mut:
	v T
	k int = 19
}

pub fn name(r Real) string {
	return match r {
		bool { 'bool' }
		string { 'string' }
	}
}
