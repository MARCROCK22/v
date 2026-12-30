type Items = []int

fn main() {
	a := Items([1, 2])
	println(typeof(a.clone()).name)
	println(typeof(a.reverse()).name)
	println(typeof(a.filter(it > 1)).name)
	println(typeof(a.sorted()).name)
	println(typeof(a.last()).name)
	println(typeof(a.repeat(2)).name)
}
