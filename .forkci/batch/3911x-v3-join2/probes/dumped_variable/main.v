struct Own {
	name int = 5
}

fn main() {
	o := Own{}
	println(dump(o).name + 1)
}
