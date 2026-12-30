struct Limits {
	size int
}

const limits = Limits{
	size: 1
}

fn f[T](_ T) {
	$for field in limits.fields {
		println(field.name)
	}
	println(limits.size)
	println('end')
}

fn main() {
	f(1)
}
