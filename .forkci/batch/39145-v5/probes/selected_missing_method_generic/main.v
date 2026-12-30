import config { Point }
import other

fn show[T](x T) {
	$for item in Point.missing.attributes {
		println('${item.name}=${item.arg}')
	}
	println(x)
}

fn main() {
	show(1)
	println(config.Point.at(3).add(4, 5))
	println(other.Point{}.add(6))
}
