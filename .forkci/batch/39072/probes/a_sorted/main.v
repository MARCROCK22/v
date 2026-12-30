type Items = []int

fn main() {
	mut a := Items([4, 5, 6])
	println(a.sorted(a > b)[0] + 1)
	println(a.sorted(a > b).first() + 1)
}
