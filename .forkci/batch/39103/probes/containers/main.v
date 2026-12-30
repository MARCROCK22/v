@[generated]
module main

struct thing {
	n int
}

struct Box[T] {
	v T
}

struct Shelf {
	box  Box[thing]
	list []Box[thing]
	ref  &Box[thing] = unsafe { nil }
	opt  ?Box[thing]
}

fn main() {
	list := [Box[thing]{thing{1}}, Box[thing]{thing{2}}]
	println(list[1].v.n)
	mut grown := []Box[thing]{}
	grown << Box[thing]{thing{3}}
	println(grown[0].v.n)
	r := &Box[thing]{
		v: thing{4}
	}
	println(r.v.n)
	m := {
		'a': Box[thing]{thing{5}}
	}
	println(m['a'].v.n)
	fixed := [Box[thing]{thing{6}}]!
	println(fixed[0].v.n)
	s := Shelf{
		box:  Box[thing]{thing{7}}
		list: list
		ref:  r
		opt:  Box[thing]{thing{8}}
	}
	println('${s.box.v.n} ${s.list[0].v.n} ${s.ref.v.n}')
	if o := s.opt {
		println(o.v.n)
	}
	nested := Box[Box[thing]]{
		v: Box[thing]{thing{9}}
	}
	println(nested.v.v.n)
	inner := Box[[]thing]{
		v: [thing{10}]
	}
	println(inner.v[0].n)
}
