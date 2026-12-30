fn show[T](x T) {
	$for item in settings.variants {
		println(typeof(item.typ).name)
	}
	println(x)
}

fn main() {
	show(1)
}
