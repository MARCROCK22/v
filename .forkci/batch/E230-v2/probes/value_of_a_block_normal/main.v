struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn show(item &Limits) {
	found := unsafe {
		limits := item
		limits
	}
	println(found.size)
	println(limits.size)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
