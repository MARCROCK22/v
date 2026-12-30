const x = [[1, 2].map(it * 2), [5].map(it)]

fn main() {
	mut n := 0
	for row in x {
		for v in row {
			n += v
		}
	}
	println(n)
	println(typeof(x).name)
	y := x[0].map(it + 1)
	println(y.last() + 1)
}
