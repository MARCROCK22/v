type Items = []int

fn main() {
	mut a := Items([4, 5, 6])
	println(a.map(it * 2)[0] + 1)
	println(a.map(it.str()).join('-') + '!')
}
