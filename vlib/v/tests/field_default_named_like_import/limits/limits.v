@[has_globals]
module limits

pub struct Span {
pub:
	low  int
	high int
}

pub fn (s Span) width() int {
	return s.high - s.low
}

pub const size = 4
pub const words = ['a', 'bc', 'def']
pub const span = Span{
	low:  2
	high: 8
}
pub const enlarge = add_ten

pub __global spare = Span{
	low:  5
	high: 9
}

fn add_ten(n int) int {
	return n + 10
}
