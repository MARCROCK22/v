struct Inner {
mut:
	n int
}

struct Limits {
mut:
	inner Inner
}

fn grow(mut i Inner) {
	i.n++
}

fn main() {
	limits := Limits{}
	grow(mut limits.inner)
	println(limits.inner.n)
}
