struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn grow[T](limits &T) {
	change := fn [limits] [T] () {
		unsafe {
			limits.size = 7
		}
	}
	change()
}

fn main() {
	own := Limits{}
	grow(&own)
	println(own.size)
	println(limits.size)
}
