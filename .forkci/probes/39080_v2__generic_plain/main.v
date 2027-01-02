type Plain = int

struct Point {
	x int
}

fn (p Point) str() string {
	return 'point ${p.x}'
}

@[assert_continues]
fn check_plain() {
	assert Plain(1) == Plain(2)
	assert [Point{1}] == [Point{2}]
}

fn check[T](x T, y T) {
	assert [x] == [y]
}

fn main() {
	check_plain()
	check(Plain(3), Plain(4))
}
