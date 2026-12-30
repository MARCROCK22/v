import app.config



fn f(_ int) {
	$for field in config.app_common.fields {
		println(field.name)
	}
	$for field in config.app_common.part.fields {
		println(field.name)
	}
	println('end')
}

fn main() {
	f(1)
}
