import config as cfg



fn f[T](_ T) {
	$for field in cfg.app_common.fields {
		println(field.name)
	}
	$for field in cfg.app_common.part.fields {
		println(field.name)
	}
	println('end')
}

fn main() {
	f(1)
}
