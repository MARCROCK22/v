fn main() {
	list := [1, 2]
	defer {
		println(list[1] or { 0 })
	}
	println(list[0] or { 0 })
}
