struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn change(limits &Limits) {
	limits.size = 3 // parameter
}

fn change_constant(x &Limits) {
	unsafe {
		limits.size = 3 // constant
	}
	println(x)
}

fn change_after(item &Limits) {
	{
		limits := unsafe { item }
		unsafe {
			limits.size = 3 // local
		}
	}
	limits.size = 3 // after the local
}

fn main() {
	own := Limits{}
	change(&own)
	change_constant(&own)
	change_after(&own)
}
