struct Limits {
mut:
	size  int
	sides []int
}

@[unsafe]
fn grow[T](item &T) {
	shrink(item)
	item.size += 5
}

fn shrink[T](item &T) {
	item.size = 0 // not unsafe
}

fn main() {
	own := Limits{}
	unsafe { grow(&own) }
	println(own.size)
}
