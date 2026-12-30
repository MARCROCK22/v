@[generated]
module main

struct thing {
	n int
}

enum level {
	low
	high
}

struct box[T] {
	v T
}

struct pair[A, B] {
	a A
	b B
}

fn (b box[T]) get() T {
	return b.v
}

fn main() {
	println(box[int]{5}.get())
	b := box[[]int]{
		v: [6]
	}
	println(b.v[0])
	size := 1
	items := [7, 8]
	if items[size] == 8 {
		println(items[size])
	}
	for i in items[size..] {
		println(i)
	}
	flags := [true, false]
	at := 0
	if flags[at] {
		println('flag')
	}
}
