module m

pub type Num = u8

fn (n Num) double() int {
	return int(n) * 2
}

pub struct Box {
pub:
	k int
	v []int = [1].map(it + int(sizeof(Num)))
}
