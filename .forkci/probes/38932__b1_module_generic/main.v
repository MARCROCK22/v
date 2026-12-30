module main

import generic
import user

struct Impl {}

fn (i Impl) name(x generic.Item) string {
	return 'impl ${x.n}'
}

struct Outer {
	generic.Item
	k generic.Kind
}

fn helper(x generic.Item) generic.Item {
	return x + generic.make(1)
}

fn by_ref(mut xs []generic.Item, m map[string]generic.Item) ?generic.Item {
	xs << m['a'] or { return none }
	return xs[0]
}

fn or_default(n int) generic.Item {
	return generic.maybe(n) or { generic.Item{-1} }
}

fn id[T](x T) T {
	return x
}

fn main() {
	n := generic.Named(Impl{})
	println(n.name(helper(generic.make(2))))
	mut xs := []generic.Item{}
	r := by_ref(mut xs, {
		'a': generic.Item{4}
	}) or { generic.make(0) }
	println(r.n)
	println(or_default(0).n)
	println(generic.must(-1) or { generic.make(77) }.n)
	println(id(generic.make(5)).twice().n)
	println(generic.wrap(generic.make(6)).get().n)
	println(generic.wrap('s').get())
	println(Outer{generic.make(8), .two}.n)
	println(Outer{generic.make(8), .two}.k)
	println(int(id(generic.Num(3))))
	e := generic.Either(generic.make(9))
	println(match e {
		generic.Item { e.n }
		string { 0 }
	})
	cb := helper
	println(cb(generic.make(10)).n)
	println(xs.map(helper(it))[0].n)
	t := spawn helper(generic.make(11))
	println(t.wait().n)
	shared sh := generic.make(12)
	rlock sh {
		println(sh.n)
	}
	if v := generic.maybe(13) {
		println(v.n)
	}
	mm := {
		1: generic.make(14)
	}
	println(mm[1] or { generic.make(0) }.n)
	println(mm)
	println(user.run(5))
	mut k := user.Keeper{}
	println(k.keep(generic.make(15)).n)
}
