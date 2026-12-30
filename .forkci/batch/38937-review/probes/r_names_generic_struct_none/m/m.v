module m

const big = 300

pub type Num = u8

fn (n Num) double() int {
	return int(n) * 2
}

struct Pair[T] {
	a T
}

pub struct Box {
pub:
	k int
	v []int = [big].map(int(Pair[Num]{ a: Num(it) }.a))
}
