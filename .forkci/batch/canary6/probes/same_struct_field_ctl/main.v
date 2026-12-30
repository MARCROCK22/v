import mid

struct Other {
	name int = 5
}

fn main() {
	println(Other{}.name)
	println(mid.Own{}.name)
}
