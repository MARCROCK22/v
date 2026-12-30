module main



type Num = int | string
type Shape = Ci | Sq

struct Sq {
	a int
}

fn (s Sq) get() int {
	return (s).a
}

struct Ci {
	r int
}

fn opt() ?Sq {
	return Sq{4}
}

fn main() {
	x := Num(5)
	if x is int { println(x + 1) }
	s := Shape(Sq{3})
	if s is Sq { println((s).a) }
	match s { Sq { println((s).a + (s).get()) } Ci { println((s).r) } }
	o := opt()
	if o != none { println((o).a) }
}
