enum Part {
	first
	second
}

struct Point {
	x int
	y string
}

const source = Point{2, 'two'}
const names = [source.y, 'three']

fn main() {
	floats := [1.5, 2, 1.5]
	println(floats.contains(2.0))
	println(floats.index(1.5))
	println(floats.last_index(1.5))
	println(floats.index(7.0))
	singles := [f32(0.1), 2]
	println(singles.contains(0.1))
	println(singles.index(2))
	println(singles.last_index(5))
	parts := [Part.second, .first]
	println(parts.contains(.first))
	println(parts.index(.first))
	points := [Point{1, 'one'}, Point{2, 'two'}, Point{1, 'one'}]
	println(points.contains(source))
	println(points.index(Point{1, 'one'}))
	println(points.last_index(Point{1, 'one'}))
	println(points.last_index(Point{}))
	rows := [[1], [2, 3]]
	println(rows.contains([2, 3]))
	println(rows.index([4]))
	println(['a', 'b', 'a'].last_index('a'))
	fixed := [Point{1, 'one'}, source]!
	println(fixed.contains(source))
	println([1, 2]!.index(2))
	println([]f64{}.contains(1.0))
	println([]string{}.last_index(''))
	println(names)
}
