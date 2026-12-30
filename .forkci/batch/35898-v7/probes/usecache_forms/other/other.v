module other

pub type Value = bool | string

pub struct Box[T] {
pub mut:
	v T
	n int = 9
}

pub fn oname(r Value) string {
	return match r {
		bool { 'obool' }
		string { 'ostring' }
	}
}
