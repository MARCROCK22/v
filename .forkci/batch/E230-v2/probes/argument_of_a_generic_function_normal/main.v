struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn describe[A](value A) string {
	return typeof(value).name
}

fn show(item &Limits) {
	{
		limits := item.size
		println(describe(limits))
	}
	println(describe(limits))
	copy := limits
	println(describe(copy))
	println(copy.size)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
