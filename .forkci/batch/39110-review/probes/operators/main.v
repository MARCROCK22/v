struct Own {
	name int = 5
	flag bool
}

fn main() {
	println(Own{}.name % 3)
	println(Own{}.name << 1)
	println(-Own{}.name)
	println(~Own{}.name)
	println(!Own{}.flag)
	println(Own{}.name + Own{}.name)
}
