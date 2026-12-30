struct Keep[T] {
	list ?[]T
}

fn f[T](list []T) int {
	o := Keep[T]{
		list: list
	}
	if o.list != none {
		return 1
	}
	return 0
}

fn main() {
	println(f([1, 2]))
}
