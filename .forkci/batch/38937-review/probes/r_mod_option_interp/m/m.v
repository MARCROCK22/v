module m

fn find(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

pub struct Box {
pub:
	k int
	v string = '${find(1)}'
}
