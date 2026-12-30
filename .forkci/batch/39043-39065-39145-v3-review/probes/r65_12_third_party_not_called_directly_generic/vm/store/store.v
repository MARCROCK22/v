module store

struct Limits {
mut:
	size int
}

const limits = Limits{}

pub fn grow() {
	limits.size = 3
}

pub fn grow_of[T](x T) {
	limits.size = 4
	println(x)
}

pub fn start() {
	grow()
}

pub fn start_of[T](x T) {
	grow_of(x)
}
