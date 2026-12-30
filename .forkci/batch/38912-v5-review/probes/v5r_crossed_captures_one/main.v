struct Item {
	n int
}

type Ref = &Item

fn main() {
	mut p := Item{1}
	mut q := Item{2}
	f := fn [mut p, mut q] () {
		x := q
		y := p
		p = Item{8}
		q = Item{9}
		println('${x.n} ${y.n} ${p.n} ${q.n}')
	}
	f()
	mut r := Ref(&Item{1})
	mut s := Ref(&Item{2})
	run(mut r, mut s)
}

fn run(mut p Ref, mut q Ref) {
	x := q
	y := p
	p = Ref(&Item{8})
	q = Ref(&Item{9})
	println('${x.n} ${y.n} ${p.n} ${q.n}')
}
