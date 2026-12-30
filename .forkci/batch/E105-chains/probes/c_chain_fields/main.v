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

const a = Outer(Box{
	inner: Leaf{5}
	named: Other{'n'}
})
const h = Holder{
	outer: a
}

fn run() {
	if a is Box && a.inner is Leaf && a.inner.size > 3 {
		println('inner')
		println(a.inner.size)
	}
	if a is Box && a.named is Other && a.named.name == 'n' {
		println('named')
	}
	if a is Box && (a.inner is Leaf && a.inner.size == 5) {
		println('right')
	}
	if h.outer is Box && h.outer.inner is Leaf && h.outer.inner.size > 3 {
		println('holder')
	}
	if a !is Box || a.inner !is Leaf || a.inner.size < 3 {
		println('wrong')
	}
}

fn main() {
	run()
}
