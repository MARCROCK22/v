struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

@[inline]
@[unsafe]
fn grow(limits &Limits) {
	limits.size += 5
}

fn main() {
	own := Limits{}
	unsafe { grow(&own) }
	println(own.size)
	println(limits.size)
}
