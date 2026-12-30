struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn show(item &Limits) {
	count := 1
	show_it := fn () {
		count := 'text'
		println(count.len)
	}
	show_it()
	println(count + 1)
	println(item.size)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
