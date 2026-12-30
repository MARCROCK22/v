fn main() {
	rows := [[1, 2], [3]]
	println((rows[0] or { []int{} })[1])
	println(rows[5] or { []int{} })
}
