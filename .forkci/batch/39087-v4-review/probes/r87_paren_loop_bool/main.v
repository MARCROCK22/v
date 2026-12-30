fn main() {
	mut list := [true]
	for mut x in list {
		println((x).str())
		println((x).str() == x.str())
	}
}
