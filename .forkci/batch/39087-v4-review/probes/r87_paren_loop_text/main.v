fn main() {
	mut list := ['a']
	for mut x in list {
		println((x).str())
		println((x).str() == x.str())
	}
}
