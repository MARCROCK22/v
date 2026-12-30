struct Own {
	name int = 5
}

const sum = Own{}.name + 1

fn main() {
	println(sum)
}
