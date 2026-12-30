struct Own {
	len  int = 3
	str  int = 4
	data int = 5
	cap  string = 'c'
}

fn main() {
	println(Own{}.len + 1)
	println(Own{}.str + 1)
	println(Own{}.data + 1)
	println(Own{}.cap + 'd')
}
