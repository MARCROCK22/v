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
	found := find(0) or {
		limits := unsafe { item }
		println(limits.size)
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
