import config { Point }

fn show[T](x T) {
	$for item in Point.add.attributes {
		println('${item.name}=${item.arg}')
	}
	println(x)
}

fn main() {
	show(1)
	println(Point.at(3).add(4) + Point.plain().x)
}
