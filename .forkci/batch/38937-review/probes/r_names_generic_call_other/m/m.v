module m

const big = 300

pub type Num = u8

fn (n Num) double() int {
	return int(n) * 2
}

fn same[T](x T) T {
	return x
}

pub struct Box {
pub:
	k int
	v []int = [big].map(int(same[Num](Num(it))))
}
