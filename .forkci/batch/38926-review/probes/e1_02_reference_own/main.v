pub struct Limits {
pub mut:
	size  int
	sides []int
}

pub const limits = Limits{
	size:  1
	sides: [1, 2]
}
pub const sides = [1, 2]

fn main() {
	l := &limits
	println(l.size)
}
