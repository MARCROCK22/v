module re

struct Own {
	clear fn (int) int = unsafe { nil }
}

const cache = Own{ clear: fn (n int) int { return n + 50 } }
const items = [5, 6]

pub fn run() int { return cache.clear(1) + items.clone().len }
