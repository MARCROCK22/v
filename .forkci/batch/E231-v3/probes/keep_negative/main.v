fn main() {
	list := [1, 2, 3]
	println(list#[-1] or { 0 })
	println(list#[-9] or { 0 })
}
