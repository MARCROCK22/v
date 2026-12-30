struct Limits {
	size int
}

const limits = Limits{
	size: 1
}

fn f(_ int) {
	$for field in limits.fields {
		println(field.name)
	}
	println(limits.size)
	println('end')
}

fn main() {
	f(1)
}
