struct Limits {
mut:
	size  int
	sides []int
}

@[unsafe]
fn grow(item &Limits) {
	item.sides << 3
}

fn main() {
	own := Limits{}
	unsafe { grow(&own) }
	println(own.sides)
}
