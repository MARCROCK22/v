import config

fn main() {
	$for field in config.limits.fields {
		println(field.name)
	}
	println(config.limits())
}
