module re

pub struct Cache {
pub:
	clear fn (int) int = unsafe { nil }
}

pub fn (c &Cache) size() int { return 40 }

pub const cache = &Cache{
	clear: fn (n int) int { return n + 1000 }
}

pub const arr = [1, 2, 3]
