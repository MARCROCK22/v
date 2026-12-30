import mid

struct Own {
	name string = 'a'
}

fn main() {
	println(mid.Own{}.name + 1)
}
