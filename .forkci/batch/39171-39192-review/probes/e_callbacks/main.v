fn main() {
	list := [fn (a int) int {
		return a -1
	} fn (a int) int {
		return -a
	}]
	println(list.len)
	println(list[0](3))
}
