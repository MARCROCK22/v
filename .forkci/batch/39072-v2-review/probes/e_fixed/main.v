type Rows = [][2]int

fn main() {
	rows := Rows([[1, 2]!, [3, 4]!])
	println(rows.last()[1] + 1)
	println(rows.first()[0] + 1)
}
