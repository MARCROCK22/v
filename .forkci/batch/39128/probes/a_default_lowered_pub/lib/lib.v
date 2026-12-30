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
	cb fn () int = fn () int {
		return 2
	}
	o Own = Own.new()
}
