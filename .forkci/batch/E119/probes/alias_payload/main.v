type Ids = []int

fn show(mut o ?Ids) {
	if o != none {
		p := &o
		println(p.len)
	}
}

fn main() {
	mut o := ?Ids(Ids([1, 2]))
	show(mut o)
}
