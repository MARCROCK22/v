module m

const big = 300

pub type Num = u8

fn (n Num) double() int {
	return int(n) * 2
}

fn find(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

pub struct Box {
pub:
	k int
	v int = if x := find(big) { int(Num(x)) } else { 0 }
}
