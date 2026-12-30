fn main() {
	mut list := [1.5]
	for mut x in list {
		println((x).str())
		println((x).str() == x.str())
	}
}
