struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn show(item &Limits) {
	if item.size == 0 {
		limits := unsafe { item }
		println(limits.size)
	} else if item.size == 1 {
		limits := unsafe { item }
		println(limits.size + 1)
	} else {
		println(limits.size)
	}
	println(limits.size)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
