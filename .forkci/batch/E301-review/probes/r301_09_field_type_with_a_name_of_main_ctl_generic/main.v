import config

struct Part {
	other int
}

fn f[T](_ T) {
	println(Part{}.other)
	common := config.Common{}
	$for field in common.part.fields {
		println(field.name)
	}
	println(common.part.depth)
	println('end')
}

fn main() {
	f(1)
}
