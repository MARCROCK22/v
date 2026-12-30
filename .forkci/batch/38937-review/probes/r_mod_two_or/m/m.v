module m

const nums = [4, 5]

fn find(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

const size = 3

pub struct Box {
pub:
	k int
	v int = nums[9] or { find(0) or { size } }
}
