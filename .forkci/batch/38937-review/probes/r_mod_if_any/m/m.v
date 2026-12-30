module m

const nums = [4, 5]

pub struct Box {
pub:
	k int
	v int = if nums.any(it > 4) { 1 } else { 2 }
}
