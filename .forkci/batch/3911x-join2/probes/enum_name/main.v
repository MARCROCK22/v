enum E {
	a
	b
}

struct Own {
	name E = .b
}

fn main() {
	println(Own{}.name)
	println(Own{}.name == .b)
}
