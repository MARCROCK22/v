struct Own {
	name int = 5
}

fn main() {
	x := Own{}.name + 1
	println(x)
}
