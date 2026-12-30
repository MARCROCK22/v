module main

import unknowns
import user

struct Impl {}

fn (i Impl) name(x unknowns.Item) string {
	return 'impl ${x.n}'
}

struct Outer {
	unknowns.Item
	k unknowns.Kind
}

fn helper(x unknowns.Item) unknowns.Item {
	return x + unknowns.make(1)
}

fn by_ref(mut xs []unknowns.Item, m map[string]unknowns.Item) ?unknowns.Item {
	xs << m['a'] or { return none }
	return xs[0]
}

fn or_default(n int) unknowns.Item {
	return unknowns.maybe(n) or { unknowns.Item{-1} }
}

fn id[T](x T) T {
	return x
}

fn main() {
	n := unknowns.Named(Impl{})
	println(n.name(helper(unknowns.make(2))))
	mut xs := []unknowns.Item{}
	r := by_ref(mut xs, {
		'a': unknowns.Item{4}
	}) or { unknowns.make(0) }
	println(r.n)
	println(or_default(0).n)
	println(unknowns.must(-1) or { unknowns.make(77) }.n)
	println(id(unknowns.make(5)).twice().n)
	println(unknowns.wrap(unknowns.make(6)).get().n)
	println(unknowns.wrap('s').get())
	println(Outer{unknowns.make(8), .two}.n)
	println(Outer{unknowns.make(8), .two}.k)
	println(int(id(unknowns.Num(3))))
	e := unknowns.Either(unknowns.make(9))
	println(match e {
		unknowns.Item { e.n }
		string { 0 }
	})
	cb := helper
	println(cb(unknowns.make(10)).n)
	println(xs.map(helper(it))[0].n)
	t := spawn helper(unknowns.make(11))
	println(t.wait().n)
	shared sh := unknowns.make(12)
	rlock sh {
		println(sh.n)
	}
	if v := unknowns.maybe(13) {
		println(v.n)
	}
	mm := {
		1: unknowns.make(14)
	}
	println(mm[1] or { unknowns.make(0) }.n)
	println(mm)
	println(user.run(5))
	mut k := user.Keeper{}
	println(k.keep(unknowns.make(15)).n)
}
