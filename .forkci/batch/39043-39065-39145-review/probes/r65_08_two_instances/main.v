struct Limits {
mut:
	size int
}

const limits = Limits{
	size: 1
}

fn grow[T](x T) {
	limits.size = 3
	println(x)
}

fn main() {
	grow(1)
	grow('a')
	println(limits.size)
}
