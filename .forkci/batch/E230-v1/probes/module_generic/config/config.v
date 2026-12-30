module config

pub struct Limits {
pub mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn count() int {
	return 4
}

pub fn show[T](item &T) {
	{
		limits := unsafe { item }
		count := limits.size
		println(count)
	}
	println(limits.size)
	println(count())
}
