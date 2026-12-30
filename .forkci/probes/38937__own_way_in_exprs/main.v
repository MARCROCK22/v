module main

const size = 3

fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub mut:
	k int
	a [2]int = [2]int{init: size}
	b []int  = [1, 2].map(it + size)
	c int    = twice(size)
	d int    = size
}

pub fn (b Box) s() string {
	return '${b.k} ${b.a} ${b.b} ${b.c} ${b.d}'
}



fn g() string {
	return Box{k: 4}.s()
}

fn main() {
	c := true
	b := if c { Box{} } else { Box{k: 1} }
	println(b.s())
	d := match c {
		true { Box{k: 2} }
		false { Box{} }
	}
	println(d.s())
	f := fn () string {
		return Box{k: 3}.s()
	}
	println(f())
	for x in [1] {
		println(Box{k: x}.s())
	}
	println("${Box{}.b} ${Box{}.c}")
	t := spawn g()
	println(t.wait())
	defer {
		println(Box{k: 8}.s())
	}
}
