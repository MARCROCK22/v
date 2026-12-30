fn main() {
	mut a := [4]int{}
	println(a[3])
	a = [4]int{init: 8}
	println(a[3])
	mut rows := [][2]int{}
	rows << [2]int{init: 6}
	println(rows[0][1])
}
