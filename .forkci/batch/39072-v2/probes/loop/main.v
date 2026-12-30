type Items = []int

fn main() {
	a := Items([1, 2, 3])
	for x in a.clone() {
		print(x + 1)
	}
	for x in a.reverse() {
		print(x + 1)
	}
	for i, x in a.filter(it > 1) {
		print(i + x)
	}
	println('')
}
