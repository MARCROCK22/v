module store

pub struct State {
pub:
	total int
}

pub fn change[T](x T) State {
	mut s := State{}
	s.total = 3
	return s
}
