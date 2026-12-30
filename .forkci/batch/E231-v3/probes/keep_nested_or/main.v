fn main() {
	rows := [[1], []int{}]
	println((rows[0] or { []int{} })[0] or { -1 })
	println((rows[1] or { []int{} })[0] or { -1 })
}
