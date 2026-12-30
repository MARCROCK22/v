import config

struct Part {
	other int
}

fn f(_ int) {
	println(Part{}.other)
	$for field in config.app_common.part.fields {
		println(field.name)
	}
	println('end')
}

fn main() {
	f(1)
}
