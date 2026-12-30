struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn change(limits &Limits) {
	limits.size = 3 // normal
}

fn change_generic[T](limits &T) {
	limits.size = 3 // generic
}

fn change_constant() {
	unsafe {
		limits.size = 3 // constant normal
	}
}

fn change_constant_generic[T](x T) {
	unsafe {
		limits.size = 3 // constant generic
	}
	println(x)
}

fn change_after[T](item &T) {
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
	change_generic(&own)
	change_constant()
	change_constant_generic(1)
	change_after(&own)
}
