struct Own {
	name &int
}

fn main() {
	x := 5
	println(*Own{ name: &x }.name + 1)
}
