fn show[T](x T) {
	$for item in Late.fields {
		println(item.name)
	}
	println(x)
}

