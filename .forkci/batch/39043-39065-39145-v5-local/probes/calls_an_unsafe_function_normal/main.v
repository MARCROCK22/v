struct Limits {
mut:
	size  int
	sides []int
}

@[unsafe]
fn grow(item &Limits) {
	item.size += 5
}

fn shrink(item &Limits) {
	unsafe { grow(item) }
	item.size = 0 // not unsafe
}

fn main() {
	own := Limits{}
	shrink(&own)
	println(own.size)
}
