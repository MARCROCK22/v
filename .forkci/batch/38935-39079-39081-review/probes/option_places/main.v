type Id = int

fn (i Id) str() string {
	return 'number ${int(i)}'
}

struct Row {
	o ?Id
	l ?[]Id
}

fn show(rows []&Row) {
	for r in rows {
		if r.o != none {
			println(r.o)
			println(r.o.str())
		}
		if r.l != none {
			println(r.l)
		}
	}
}

fn main() {
	show([&Row{Id(1), [Id(2)]}])
	mut o := ?Id(Id(3))
	if o != none {
		println(o)
	}
	o = none
	if o == none {
		println('none')
	} else {
		println(o)
	}
	o = Id(4)
	if o == none {
		return
	}
	println(o)
}
