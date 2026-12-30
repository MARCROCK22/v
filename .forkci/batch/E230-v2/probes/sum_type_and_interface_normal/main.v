struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

type Value = Limits | int

interface Sized {
	size int
}

fn show(item &Limits) {
	value := Value(*item)
	if value is Limits {
		limits := value
		println(limits.size)
	}
	println(limits.size)
	match value {
		Limits {
			limits := value.size
			println(limits)
		}
		int {}
	}
	println(limits.size)
	{
		limits := Sized(*item)
		println(limits.size)
	}
	println(limits.size)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
