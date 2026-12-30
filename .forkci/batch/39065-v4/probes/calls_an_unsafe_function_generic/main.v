struct Limits {
mut:
	size  int
	sides []int
}

@[unsafe]
fn grow[T](item &T) {
	item.size += 5
}

fn shrink[T](item &T) {
	unsafe { grow(item) }
	item.size = 0 // not unsafe
}

fn main() {
	own := Limits{}
	shrink(&own)
	println(own.size)
}
