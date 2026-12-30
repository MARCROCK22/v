module store

pub struct State {
pub:
	total int
}

pub fn change() State {
	mut s := State{}
	s.total = 3
	return s
}
