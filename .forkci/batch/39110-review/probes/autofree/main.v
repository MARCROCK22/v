struct Own {
	name string
	n    int = 5
}

fn main() {
	x := 'q'.repeat(3)
	println(Own{ name: x + 'a' }.name + 'b')
	println(Own{ name: x + 'a' }.n + 1)
	println(x)
}
