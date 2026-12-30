module other

pub struct Box {
pub:
	n int = 8
}

pub fn f() string {
	return Box{}.n.str()
}
