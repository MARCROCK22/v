interface Named {
	name string
}

struct Own {
	name string = 'x'
}

fn main() {
	println(Named(Own{}).name)
}
