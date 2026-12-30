struct Own {
	name int = 5
}

fn main() {
	println([Own{}.name + 1, Own{ name: 6 }.name + 1])
}
