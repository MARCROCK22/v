struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn show(item &Limits) {
	{
		limits := unsafe { item }
		println(limits.size)
	}
	println(limits.size)
}

fn main() {
	own := Limits{}
	show(&own)
}
