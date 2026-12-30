import b

const size = 100

struct C {
	b.B
	x []int = [1].map(it + size)
}

fn main() {
	c := C{}
	println("${c.v} ${c.in1.v} ${c.in2.v} ${c.w} ${c.x}")
	d := b.B{}
	println("${d.v} ${d.in1.v} ${d.in2.v} ${d.w}")
}
