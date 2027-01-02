struct Local {
	name ?string
	typ  int
}

struct Point {
mut:
	x int
	y int
}

fn locals(names []?string) []Local {
	assert names.len > 0
	return names.map(Local{ name: it })
}

fn show(name ?string) string {
	return name or { '-' }
}

fn main() {
	names := [?string('a'), none, ?string('bc')]
	for l in locals(names) {
		println(show(l.name))
	}
	mut list := []?string{}
	list << none
	list << 'x'
	list << names[2]
	println(list.len)
	for s in list {
		if text := s {
			println('some ' + text)
		} else {
			println('none')
		}
	}
	list[0] = 'first'
	list[1] = none
	println(show(list[0]) + show(list[1]))
	first := list[0] or { 'no' }
	println(first)
	mut numbers := []?int{len: 3}
	numbers[1] = 5
	mut sum := 0
	for n in numbers {
		sum += n or { 100 }
	}
	println(sum)
	copy := numbers.clone()
	numbers[1] = none
	println(copy[1] or { -1 })
	println(numbers[1] or { -1 })
	mut points := [?Point(none), ?Point(Point{1, 2})]
	p := points[1] or { Point{} }
	points[1] = Point{3, 4}
	q := points[1] or { Point{} }
	println(p.x + q.y)
	println(names)
	println(numbers)
	println(numbers[7] or { 8 })
	if n := copy[1] {
		println(n)
	}
	if n := copy[2] {
		println(n)
	} else {
		println('no element')
	}
	if n := copy[9] {
		println(n)
	} else {
		println('no index')
	}
}
