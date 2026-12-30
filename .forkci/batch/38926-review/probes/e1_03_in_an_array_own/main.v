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
	mut refs := []&Limits{}
	refs << &limits
	refs[0].size = 3
	println(limits.size)
}
