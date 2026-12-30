fn show[T](x T) {
	$for item in settings.values {
		println(item.name)
	}
	println(x)
}

fn main() {
	show(1)
}
