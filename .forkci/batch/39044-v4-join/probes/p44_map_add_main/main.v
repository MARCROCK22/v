fn main() {
	mut a := [1, 2]
	for mut x in a {
		println([10].map(it + x))
		println([10, 20].map(x + it))
		println([10].map(it - x))
		println([10].map(x - it))
		println([[1, 2], [3]].map(it.map(it + x)))
		l := [10].map(it + x)
		println(l[0] + 1)
		x = 5
		println(l)
		println([1, 2]!.map(it + x))
	}
	mut sizes := [u64(3)]
	for mut size in sizes {
		println([u64(1)].map(it + size))
	}
}
