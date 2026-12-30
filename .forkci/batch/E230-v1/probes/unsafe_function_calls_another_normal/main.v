struct Limits {
mut:
	size  int
	sides []int
}

@[unsafe]
fn grow(item &Limits) {
	shrink(item)
	item.size += 5
}

fn shrink(item &Limits) {
	item.size = 0 // not unsafe
}

fn main() {
	own := Limits{}
	unsafe { grow(&own) }
	println(own.size)
}
