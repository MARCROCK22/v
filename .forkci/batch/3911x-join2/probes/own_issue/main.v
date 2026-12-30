import mid

struct Own {
	name int = 5
}

fn main() {
	println(Own{}.name + 1)
	println(mid.Own{}.name)
}
