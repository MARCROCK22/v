import mid

struct Own {
	name string = 'a'
}

fn main() {
	println(mid.sum())
	println(Own{}.name)
}
