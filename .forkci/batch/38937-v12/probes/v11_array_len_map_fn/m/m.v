module m

pub struct Circle {
pub:
	r int = 7
	q int = 8
}

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v []map[string]int = []map[string]int{len: 2}
}
