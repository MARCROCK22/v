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
	mut l := unsafe { &limits }
	l.size = 3
	println(limits.size)
}
