struct Own {
	name int = 5
}

fn main() {
	o := Own{}
	println(Own{ ...o, name: 8 }.name + 1)
}
