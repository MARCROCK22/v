struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn find(size int) ?&Limits {
	if size == 0 {
		return none
	}
	return &Limits{
		size: size
	}
}

fn show(item &Limits) {
	if limits := find(item.size) {
		println(limits.size)
	}
	println(limits.size)
	if limits := find(0) {
		println(limits.size + 10)
	} else {
		println(limits.size + 20)
	}
	println(limits.size)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
