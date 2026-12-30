struct Own {
	name int = 5
}

fn own() Own {
	return Own{}
}

fn main() {
	println(own().name + 1)
}
