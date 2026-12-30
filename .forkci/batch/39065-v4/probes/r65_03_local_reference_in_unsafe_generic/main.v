struct Limits {
mut:
	size int
}

const limits = Limits{
	size: 1
}

fn grow[T](item &T) {
	limits := unsafe { item }
	unsafe {
		limits.size = 3
	}
}

fn main() {
	mut own := Limits{}
	grow(&own)
	println(own.size)
	println(limits.size)
}
