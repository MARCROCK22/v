@[generated]
module shapes

struct thing {
	n int
}

struct Box[T] {
	v T
}

fn (b Box[T]) get() T {
	return b.v
}

struct Outer {
	Box[thing]
	name string
}

fn new_outer(n int) Outer {
	return Outer{
		Box:  Box[thing]{thing{n}}
		name: 'o'
	}
}

pub fn direct(n int) int {
	o := new_outer(n)
	return o.get().n
}

pub fn through_value(n int) int {
	o := new_outer(n)
	f := o.get
	return f().n
}
