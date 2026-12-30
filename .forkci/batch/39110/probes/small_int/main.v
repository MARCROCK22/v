struct Own {
	name u8 = 5
}

fn main() {
	println(Own{}.name + 1)
}
