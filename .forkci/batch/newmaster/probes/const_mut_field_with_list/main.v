struct Inner {
mut:
	n int
}

struct Limits {
mut:
	inner Inner
	sides []int
}

const limits = Limits{
	sides: [1, 2]
}

fn grow(mut i Inner) {
	i.n++
}

fn main() {
	grow(mut limits.inner)
	println(limits.inner.n)
}
