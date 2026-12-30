import config

struct Part {
	other int
}

struct Own {
	config.Common
}

fn f[T](_ T) {
	println(Part{}.other)
	own := Own{}
	$for field in own.part.fields {
		println(field.name)
	}
	println(own.part.depth)
	println('end')
}

fn main() {
	f(1)
}
