struct Own {
	name []int = [1, 2]
}

fn main() {
	println(Own{}.name[0] + 1)
}
