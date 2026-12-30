struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

@[unsafe]
fn grow[T](limits &T) {
	limits.size++
}

fn main() {
	own := Limits{}
	unsafe { grow(&own) }
	println(own.size)
	println(limits.size)
}
