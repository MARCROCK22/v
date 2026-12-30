struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn show(item &Limits) {
	defer {
		println(limits.size + 30)
	}
	{
		limits := unsafe { item }
		show_it := fn [limits] () {
			println(limits.size)
		}
		show_it()
	}
	double := fn (limits int) int {
		return limits * 2
	}
	println(double(4))
	println(limits.size)
	println([1, 2].map(fn (limits int) int {
		return limits + 1
	}))
	println(limits.size)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
