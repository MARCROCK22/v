struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn pair(size int) (int, string) {
	return size, 'text'
}

fn show(item &Limits) {
	{
		limits, other := pair(item.size)
		println('${limits + 1} ${other}')
	}
	println(limits.size)
	{
		other, limits := if item.size == 5 { 1, 'a' } else { 2, 'b' }
		println('${other + 1} ${limits.len}')
	}
	println(limits.size)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
