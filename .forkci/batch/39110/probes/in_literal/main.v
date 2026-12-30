struct Own {
	name int = 5
}

fn main() {
	println(Own{ name: Own{}.name + 1 }.name)
}
