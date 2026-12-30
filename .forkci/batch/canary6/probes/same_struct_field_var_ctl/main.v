import mid

struct Own {
	name int = 5
}

fn main() {
	o := Own{}
	println(o.name)
	println(mid.Own{}.name)
}
