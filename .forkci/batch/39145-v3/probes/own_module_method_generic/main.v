import config

fn main() {
	config.show(1)
	println(config.Point.at(3).add(4) + config.Point.plain().x)
}
