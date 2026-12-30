import other

struct Limits {
	low  int
	high int
}

struct Settings {
	limits Limits
}

fn main() {
	config := Settings{}
	$for field in config.limits.fields {
		println(field.name)
	}
	println(config.limits.low)
	println(other.value())
}
