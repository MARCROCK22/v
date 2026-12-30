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
	limits.inner.n++
	println(limits.inner.n)
}
