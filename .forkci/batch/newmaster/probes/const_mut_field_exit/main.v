struct Inner {
mut:
	n int
}

struct Limits {
mut:
	inner Inner
}

const limits = Limits{}

fn grow(mut i Inner) {
	i.n++
}

fn main() {
	grow(mut limits.inner)
	println(limits.inner.n)
}
