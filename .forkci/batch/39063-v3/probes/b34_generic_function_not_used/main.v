fn show[T](x T) {
	$for item in settings.fields {
		println(item.name)
	}
	println(x)
}

fn main() {
	println('end')
}
