struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn show(item &Limits) {
	for i in 0 .. 1 {
		limits := unsafe { item }
		println(limits.size + i)
	}
	println(limits.size)
	for i := 0; i < 1; i++ {
		limits := unsafe { item }
		println(limits.size + i)
	}
	println(limits.size)
	for size in [7] {
		limits := size
		println(limits)
	}
	println(limits.size)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
