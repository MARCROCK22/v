const saved = pair()

fn pair() [2]Point {
	return [Point{1}, Point{2}]!
}

struct Point {
	x int
}

fn main() {
	println(saved[1].x)
	println(saved)
	for p in saved {
		println(p.x)
	}
}
