fn double(n int) int {
	return n * 2
}

fn total[T](n int, value T) int {
	mut point := struct {
		x: double(n)
		y: n
	}
	point.x = 5
	return point.x + point.y
}

fn main() {
	println(total(1, 'a'))
}
