type Items = []int

fn main() {
	mut a := Items([4, 5, 6])
	println(a.first() + 1)
	println(-a.first())
	println(a.first() == 4)
	println(a.first() < a.last())
}
