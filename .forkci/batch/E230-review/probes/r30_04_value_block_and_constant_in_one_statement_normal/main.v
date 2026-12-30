struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn add(a int, b int) int {
	return a + b
}

fn show(item &Limits) {
	println(add(if item.size > 3 {
		limits := unsafe { item }
		limits.size
	} else {
		0
	}, limits.size))
	println(limits.size + 10)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
