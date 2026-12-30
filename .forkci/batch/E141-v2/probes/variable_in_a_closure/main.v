import other

struct Limits {
	low int
}

struct Settings {
	limits Limits
}

fn main() {
	config := Settings{}
	show := fn [config] () {
		$for field in config.limits.fields {
			println(field.name)
		}
	}
	show()
	println(other.value())
}
