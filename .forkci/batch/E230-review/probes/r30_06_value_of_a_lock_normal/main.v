struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn show(item &Limits) {
	shared state := Limits{
		size: 3
	}
	size := lock state {
		limits := unsafe { item }
		limits.size + state.size
	}
	println(size + limits.size)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
