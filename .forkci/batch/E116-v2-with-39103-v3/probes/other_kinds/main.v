@[generated]
module main

enum level {
	low
	high
}

type count = int

struct point {
	x int
}

struct circle {
	r int
}

type shape = circle | point

interface sized {
	size() int
}

fn (p point) size() int {
	return p.x
}

struct Box[T] {
	v T
}

fn main() {
	println(Box[level]{level.high}.v)
	println(int(Box[count]{count(3)}.v))
	s := Box[shape]{
		v: point{4}
	}
	println(match s.v {
		circle { 'circle ${s.v.r}' }
		point { 'point ${s.v.x}' }
	})
	i := Box[sized]{
		v: point{5}
	}
	println(i.v.size())
}
