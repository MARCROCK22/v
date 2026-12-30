module zone

struct State {
pub mut:
	n int = 4
}

pub fn state() State {
	return State{}
}
