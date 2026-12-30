enum Color {
	red
	blue
}

struct Own {
	name Color = .blue
}

fn main() {
	println(Own{}.name == .blue)
	println(Own{}.name.str() + 'x')
	println(Own{}.name)
}
