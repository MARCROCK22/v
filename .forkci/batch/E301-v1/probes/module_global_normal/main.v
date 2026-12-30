import config

fn show() {
	$for field in config.app_settings.fields {
		println(field.name)
	}
	$for field in config.app_settings.inner.fields {
		println(field.name)
	}
	println(config.app_settings.width)
}

fn main() {
	show()
	config.show_own()
}
