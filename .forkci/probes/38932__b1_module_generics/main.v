module main

import generics
import user

struct Impl {}

fn (i Impl) name(x generics.Item) string {
	return 'impl ${x.n}'
}

struct Outer {
	generics.Item
	k generics.Kind
}

fn helper(x generics.Item) generics.Item {
	return x + generics.make(1)
}

fn by_ref(mut xs []generics.Item, m map[string]generics.Item) ?generics.Item {
	xs << m['a'] or { return none }
	return xs[0]
}

fn or_default(n int) generics.Item {
	return generics.maybe(n) or { generics.Item{-1} }
}

fn id[T](x T) T {
	return x
}

fn main() {
	n := generics.Named(Impl{})
	println(n.name(helper(generics.make(2))))
	mut xs := []generics.Item{}
	r := by_ref(mut xs, {
		'a': generics.Item{4}
	}) or { generics.make(0) }
	println(r.n)
	println(or_default(0).n)
	println(generics.must(-1) or { generics.make(77) }.n)
	println(id(generics.make(5)).twice().n)
	println(generics.wrap(generics.make(6)).get().n)
	println(generics.wrap('s').get())
	println(Outer{generics.make(8), .two}.n)
	println(Outer{generics.make(8), .two}.k)
	println(int(id(generics.Num(3))))
	e := generics.Either(generics.make(9))
	println(match e {
		generics.Item { e.n }
		string { 0 }
	})
	cb := helper
	println(cb(generics.make(10)).n)
	println(xs.map(helper(it))[0].n)
	t := spawn helper(generics.make(11))
	println(t.wait().n)
	shared sh := generics.make(12)
	rlock sh {
		println(sh.n)
	}
	if v := generics.maybe(13) {
		println(v.n)
	}
	mm := {
		1: generics.make(14)
	}
	println(mm[1] or { generics.make(0) }.n)
	println(mm)
	println(user.run(5))
	mut k := user.Keeper{}
	println(k.keep(generics.make(15)).n)
}
