type Items = []int

fn main() {
	mut a := Items([4, 5, 6])
	println(a.clone()[0] + 1)
	println(a.clone().last() + 1)
	println(a.clone().len)
	println(a.clone() == a)
	mut b := a.clone()
	b << 7
	println(b.last() + 1)
}
