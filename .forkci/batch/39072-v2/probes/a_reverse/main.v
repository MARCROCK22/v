type Items = []int

fn main() {
	mut a := Items([4, 5, 6])
	println(a.reverse()[0] + 1)
	println(a.reverse().first() + 1)
}
