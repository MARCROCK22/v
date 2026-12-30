struct Own {
	name int = 5
}

fn main() {
	println(dump(Own{}).name + 1)
}
