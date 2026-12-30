struct Own {
	name []int = [1, 2]
}

fn main() {
	println(Own{}.name.len)
	mut l := Own{}.name.clone()
	l << 3
	println(l)
}
