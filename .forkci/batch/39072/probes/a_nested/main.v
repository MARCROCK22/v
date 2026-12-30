type Items = [][]int

fn main() {
	mut a := Items([[1, 2], [3, 4]])
	println(a.last()[0] + 1)
	println(a.last().last() + 1)
	println(a.clone()[0][1] + 1)
}
