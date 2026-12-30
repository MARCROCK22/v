struct Limits {
mut:
	size  int
	sides []int
}

struct Other {
mut:
	size int
}

@[unsafe]
fn grow[T](item &T) {
	item.size += 5
}

fn main() {
	own := Limits{}
	other := Other{
		size: 2
	}
	unsafe {
		grow(&own)
		grow(&other)
	}
	println(own.size)
	println(other.size)
}
