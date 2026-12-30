type Items = []f64

fn main() {
	mut a := Items([1.5, 2.5])
	println(a.last() + 1)
	println(a.first() / 2)
}
