@[generated]
module main

enum level {
	low
	high
}

struct Box[T] {
	v T
}

fn first[K, V](m map[K]V) V {
	for _, v in m {
		return v
	}
	panic('empty')
}

fn main() {
	m := {
		level.low: 'a'
	}
	println(m[level.low])
	b := Box[map[level]int]{
		v: {
			level.high: 6
		}
	}
	println(b.v[level.high])
	println(first({
		level.high: 7
	}))
}
