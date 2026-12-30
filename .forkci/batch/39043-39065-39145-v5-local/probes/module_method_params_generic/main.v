import config
import other

fn show[T](x T) {
	$for item in config.Point.add.params {
		println(item.name)
	}
	$for item in other.Point.add.params {
		println(item.name)
	}
	println(x)
}

fn main() {
	show(1)
	println(config.Point.at(3).add(4, 5))
	println(other.Point{}.add(6))
}
