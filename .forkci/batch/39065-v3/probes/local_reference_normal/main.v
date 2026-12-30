struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn grow(item &Limits) {
	if item.size == 0 {
		limits := unsafe { item }
		unsafe {
			limits.size += 5
		}
	}
	println(limits.size)
}

fn main() {
	own := Limits{}
	grow(&own)
	println(own.size)
}
