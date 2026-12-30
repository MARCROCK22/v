fn main() {
	mut list := [{
		'a': 1
	}]
	for mut x in list {
		println((x).str())
		println((x).str() == x.str())
	}
}
