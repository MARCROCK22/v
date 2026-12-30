module other

pub type Unrelated = bool | string

pub struct Crate[T] {
pub mut:
	v T
	n int = 9
}

pub fn oname(r Unrelated) string {
	return match r {
		bool { 'obool' }
		string { 'ostring' }
	}
}
