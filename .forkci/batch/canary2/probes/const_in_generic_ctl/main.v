struct Limits {
mut:
	size int
}

const limits = Limits{}

fn grow(by int) {
	limits.size += 3
	println(by)
}

fn main() {
	grow(1)
	println(limits.size)
}
