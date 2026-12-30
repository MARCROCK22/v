type Items = []int

fn main() {
	mut a := Items([4, 5, 6])
	println(a.last() + 1)
	println(1 + a.last())
	println(a.last() * 2 - a.last())
}
