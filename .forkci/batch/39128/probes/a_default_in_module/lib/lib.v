module lib

pub struct Own {
pub:
	n int
}

pub fn Own.new() Own {
	return Own{4}
}

pub struct Box {
pub:
	o Own = Own.new()
}

pub fn f() int {
	return Box{}.o.n
}
