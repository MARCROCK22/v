enum Light {
	red
	green
	blue
}

enum Paint {
	blue
	green
	red
}

fn paint(l Light) Paint {
	return if l == Light.red { Paint.red } else { Paint.blue }
}

fn main() {
	println(paint(Light.red))
}
