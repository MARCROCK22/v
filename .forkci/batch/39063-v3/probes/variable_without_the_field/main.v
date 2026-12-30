import other

struct Settings {
	low int
}

fn main() {
	config := Settings{}
	$for field in config.limits.fields {
		println(field.name)
	}
	println(config.low + other.value())
}
