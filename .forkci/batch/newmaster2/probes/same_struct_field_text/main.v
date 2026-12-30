import mid

struct Own {
	name int = 5
}

fn main() {
	println('${Own{}.name}')
	println(mid.Own{}.name)
}
