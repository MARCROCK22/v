struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn show(item &Limits) {
	found := match item.size {
		5 {
			limits := unsafe { item }
			limits
		}
		else {
			unsafe { item }
		}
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
