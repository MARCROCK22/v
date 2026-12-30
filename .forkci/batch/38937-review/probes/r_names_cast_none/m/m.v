module m

const big = 300

pub type Num = u8

fn (n Num) double() int {
	return int(n) * 2
}

pub struct Box {
pub:
	k int
	v []int = [big, 2].map(int(Num(it)))
}
