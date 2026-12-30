struct Leaf {
	size int
}

struct Other {
	name string
}

type Inner = Leaf | Other

interface Named {
	name string
}

struct Box {
	inner Inner
	named Named
	maybe ?int
}

type Outer = Box | int

struct Holder {
	outer Outer
}

fn main() {
	b := Box{
		inner: Leaf{5}
		named: Other{'n'}
		maybe: 4
	}
	if b.maybe != none && b.maybe > 3 {
		println(b.maybe)
	}
	if b.maybe == none || b.maybe < 3 {
		println('wrong')
	}
	mut c := b.inner
	if c is Leaf && c.size == 5 {
		c = Other{'x'}
	}
	println(c is Other)
}
