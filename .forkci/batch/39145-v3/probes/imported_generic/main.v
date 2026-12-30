import config

fn show[T](x T) {
	$for item in config.Point.at.attributes {
		println('${item.name}=${item.arg}')
	}
	println(x)
}

fn main() {
	show(1)
	println(config.Point.at(3).add(4) + config.Point.plain().x)
}
