struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn (l Limits) total() int {
	return l.size
}

fn show[T](item &T) {
	$for field in T.fields {
		limits := field.name
		println(limits)
	}
	println(limits.size)
	$if T is Limits {
		limits := unsafe { item }
		println(limits.size)
	}
	println(limits.size)
	$for method in T.methods {
		limits := method.name
		println(limits)
	}
	println(limits.total())
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
