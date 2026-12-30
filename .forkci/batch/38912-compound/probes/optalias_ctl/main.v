type Maybe = ?int

fn num(o Maybe) int {
	return o or { -1 }
}

fn main() {
	mut o := Maybe(?int(3))
	
	println(num(o))
	if v := o {
		println(v)
	}
	c := o
	println(num(c))
	
}
