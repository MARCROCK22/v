struct Limits {
mut:
	size int
}

const limits = Limits{
	size: 1
}

fn main() {
	limits.size = 3
	println(limits.size)
}
