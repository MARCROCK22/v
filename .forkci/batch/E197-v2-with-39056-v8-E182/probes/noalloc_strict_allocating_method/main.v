struct Point {
	n int
}

fn (p Point) size[T](x T) int {
	return [x, x].len + p.n
}

fn wait(c chan int) int {
	return <-c
}

fn (p Point) pending[T](x T) int {
	c := chan int{cap: 1}
	c <- int(x)
	return wait(c)
}

@[noalloc: strict]
fn total(p Point) int {
	return p.size[int](5) + p.pending[int](5)
}

fn main() {
	println(total(Point{2}))
}
