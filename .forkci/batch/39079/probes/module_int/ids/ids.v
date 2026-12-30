module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub type Val = string | Id

pub struct Box {
pub:
	o ?Id
	l ?[]Id
}

pub fn show() {
	v := Val(Id(1))
	println(v)
	println('${v}')
	b := Box{
		o: Id(2)
		l: [Id(3)]
	}
	if b.o != none {
		println(b.o)
		println(b.o.str())
	}
	if b.l != none {
		println(b.l)
	}
	o := ?Id(Id(4))
	if o != none {
		println('${o}')
		println(o.str())
	}
	if v is Id {
		println('${v}')
		println(v.str())
	}
	value(Id(5))
	generic(Id(6))
}

fn value(o ?Id) {
	if o != none {
		println('${o} ${o.str()}')
	}
}

pub fn generic[T](x T) {
	o := ?T(x)
	if o != none {
		println('${o}')
	}
}
