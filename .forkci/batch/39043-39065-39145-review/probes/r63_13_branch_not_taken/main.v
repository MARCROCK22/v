fn main() {
	$if windows {
		$for field in settings.fields {
			println(field.name)
		}
	}
	println('end')
}
