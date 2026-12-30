module m

pub const size = 3
pub fn find(n int) ?int {
	return if n > 0 { n } else { none }
}

pub struct Box1 {
pub:
	v fn (int) int = fn (n int) int {
		return find(0) or { size + n }
	}
}

pub struct Box2 {
pub:
	v fn (int) int = fn (n int) int {
		return find(0) or { size + n }
	}
}

pub struct Box3 {
pub:
	v fn (int) int = fn (n int) int {
		return find(0) or { size + n }
	}
}

pub struct Box4 {
pub:
	v fn (int) int = fn (n int) int {
		return find(0) or { size + n }
	}
}
