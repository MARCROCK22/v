import json2

struct Point {
	x int
	y ?string
}

struct Line {
	points []Point
	names  map[string]int
}

fn main() {
	text := json2.encode(Line{
		points: [Point{
			x: 1
		}]
		names:  {
			'a': 1
		}
	})
	println(text)
	println(json2.decode[Line](text)!)
}
