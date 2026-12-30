module one

pub const step = grow

fn grow(mut l []int) int {
	l << 1
	return l.len
}
