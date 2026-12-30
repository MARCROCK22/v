import config

fn show[T](_ T) {
	$for field in config.app_settings.fields {
		println(field.name)
	}
	$for field in config.app_settings.inner.fields {
		println(field.name)
	}
	println(config.app_settings.width)
}

fn main() {
	show(1)
	config.show_own()
}
