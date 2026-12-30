import m

struct Mine {
mut:
	n int
}

fn main() {
	shared size := Mine{
		n: 500
	}
	println(m.Box{}.s())
	rlock size {
		println(m.Box{}.s() + " ${size.n}")
	}
}
