fn main() {
	$for item in settings.fields {
		println(item.name)
	}
	$for item in options.values {
		println(item.name)
	}
	println(missing)
}
