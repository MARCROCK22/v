type Id = int

struct Own {
	name Id = 5
}

fn main() {
	println(Own{}.name + 1)
	println('${Own{}.name + 1}')
}
