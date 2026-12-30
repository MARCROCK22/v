struct Limits {
mut:
	size  int
	sides []int
}

const limits = 'text'

const sizes = [7, 8]

const ages = {
	'ann': 30
}

fn show(item &Limits) {
	{
		limits := unsafe { item }
		sizes := limits.size
		ages := 'none'
		println('${limits.size} ${sizes} ${ages}')
	}
	println(limits)
	println(limits.len)
	println(sizes)
	println(sizes[1])
	for size in sizes {
		println(size)
	}
	println(ages['ann'])
	println(ages.len)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
