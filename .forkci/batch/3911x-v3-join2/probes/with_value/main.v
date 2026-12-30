struct Own {
	name int = 5
}

fn main() {
	println(Own{ name: 7 }.name + 1)
}
