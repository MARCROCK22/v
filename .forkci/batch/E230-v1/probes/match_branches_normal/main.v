struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn show(item &Limits) {
	match item.size {
		1 {
			limits := unsafe { item }
			println(limits.size + 10)
		}
		5 {
			limits := unsafe { item }
			println(limits.size)
		}
		else {
			println(limits.size + 20)
		}
	}
	println(limits.size)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
