module lib

struct Box[T] {
	value T
}

pub fn used() int {
	return 1
}

fn count(b ...Box[int]) int {
	if b.len == 0 {
		return 0
	}
	return b[0].value
}

pub fn unused() int {
	return count()
}
