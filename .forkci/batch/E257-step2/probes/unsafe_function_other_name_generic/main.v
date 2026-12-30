struct Limits {
mut:
	size  int
	sides []int
}

@[unsafe]
fn grow[T](item &T) {
	item.size += 5
}

fn main() {
	own := Limits{}
	unsafe { grow(&own) }
	println(own.size)
}
