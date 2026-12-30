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

fn make(n int) box[thing] {
	return box[thing]{
		v: thing{n}
	}
}

fn main() {
	println(box[thing]{thing{5}}.v.n)
	b := box[thing]{
		v: thing{6}
	}
	println(b.get().n)
	println(make(7).get().n)
	r := &box[thing]{
		v: thing{8}
	}
	println(r.v.n)
	println(box[thing]{}.v.n)
	println(box[level]{level.high}.get())
	list := [box[thing]{thing{1}}, box[thing]{thing{2}}]
	println(list[1].v.n)
	for item in [box[thing]{thing{3}}] {
		println(item.v.n)
	}
	if b.get().n == box[thing]{thing{6}}.v.n {
		println('same')
	}
}
