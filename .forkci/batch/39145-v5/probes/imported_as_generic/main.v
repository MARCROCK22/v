import config as c

fn show[T](x T) {
	$for item in c.Point.at.attributes {
		println('${item.name}=${item.arg}')
	}
	println(x)
}

fn main() {
	show(1)
	println(c.Point.at(3).add(4) + c.Point.plain().x)
}
