import other

struct Limits {
	low  int
	high int
}

struct Settings {
	limits Limits
}

fn show(config Settings) {
	$for field in config.limits.fields {
		println(field.name)
	}
}

fn show_of[T](config Settings, value T) {
	$for field in config.limits.fields {
		println(field.name)
	}
	println(value)
}

fn main() {
	show(Settings{})
	show_of(Settings{}, 1)
	println(other.value())
}
