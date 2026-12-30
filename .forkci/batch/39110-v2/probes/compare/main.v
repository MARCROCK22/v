struct Own {
	name int = 5
}

fn main() {
	println(Own{}.name + 1 == 6)
	println(Own{}.name + 1 > 6)
}
