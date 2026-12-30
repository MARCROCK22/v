struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn show(item &Limits) {
	outer: for i in 0 .. 3 {
		limits := unsafe { item }
		for {
			if i == 1 {
				break outer
			}
			println(limits.size + i)
			break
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
