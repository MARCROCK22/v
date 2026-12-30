import other

struct Limits {
	low int
}

struct Settings {
	limits Limits
}

fn main() {
	for config in [Settings{}] {
		$for field in config.limits.fields {
			println(field.name)
		}
	}
	println(other.value())
}
