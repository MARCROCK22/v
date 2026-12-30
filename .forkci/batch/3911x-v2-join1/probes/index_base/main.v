struct Own {
	name int = 5
}

fn main() {
	println([Own{}][0].name + 1)
}
