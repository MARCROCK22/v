module m

pub const size = 3

@[params]
pub struct Wants {
pub:
	n int = match size {
		3 { 1 }
		else { 2 }
	}
}

pub fn wants(w Wants) int {
	return w.n
}

pub struct Box {
pub:
	k int
	v int = wants()
}
