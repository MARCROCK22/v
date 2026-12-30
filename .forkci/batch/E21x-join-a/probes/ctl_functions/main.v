fn main() {
	list := [fn (a int) int {
		return a + 1
	}, fn (a int) int {
		return a + 2
	}]
	println(list[1](1))
	empty := []fn (int) int{}
	println(empty.len)
}
