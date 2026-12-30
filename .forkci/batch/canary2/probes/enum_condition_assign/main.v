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
	mut p := Paint.green
	p = if l == .red { Paint.red } else { Paint.blue }
	return p
}

fn main() {
	println(paint(Light.red))
}
