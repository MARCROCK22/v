import config

fn show[T](x T) {
	$for attr in config.Point.at.attributes {
		println(attr.name)
	}
	println(x)
}

fn main() {
	show(1)
	println(config.Point.at(3).x)
}
