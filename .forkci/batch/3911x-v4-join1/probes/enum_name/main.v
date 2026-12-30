enum Kind {
	a
	b
}

struct Own {
	name Kind = .b
}

fn main() {
	println(Own{}.name)
	println(Own{}.name == .b)
}
