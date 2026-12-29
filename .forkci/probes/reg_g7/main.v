struct Box {}
struct Q { mut: a int }
fn (b Box) set[T](x T) string { return '${T.name}:${x}' }
fn (b Box) id[T](x T) T { return x }
fn (b Box) opt[T](x T) ?T { return x }
fn (b Box) res[T](x T) !T { return x }
fn (b Box) arr[T](x T) []T { return [x, x] }
fn (b Box) mp[T](x T) map[string]T { return {'k': x} }
fn (b Box) tup[T](x T) (T, string) { return x, T.name }
fn (b Box) me[T](_ T) Box { return b }
struct H { v int s string }
fn run() !int {
	mut n := 1
	b := Box{}
	mut st := 'ab'
	mut q := Q{7}
	f := fn [mut n, b, mut st, mut q] () !int {
		n++
		println(b.set(n).len)
		println(b.set(n).to_upper())
		println(b.set(n)[0])
		println(b.id(n) + 1)
		println(b.id(b.id(n)))
		println(b.me(n).set(n))
		x := b.opt(n) or { 0 }
		println(x)
		y := b.res(n)!
		println(y)
		if z := b.opt(n) { println(z) }
		for w in b.arr(n) { println(w) }
		println(b.arr(n)[0] + 1)
		println(b.mp(n)['k'] + 1)
		t, u := b.tup(n)
		println('${t} ${u}')
		mut acc := []int{}
		acc << b.id(n)
		acc << b.arr(n)
		println(acc)
		h := H{ v: b.id(n), s: b.set(n) }
		println(h)
		m := { b.id(st): b.id(n) }
		println(m)
		match b.id(n) { 2 { println('two') } else { println('else') } }
		assert b.id(n) == 2
		println(b.id(q).a)
		println(b.id(st) + 'c')
		n = b.id(n) + 5
		n += b.id(n)
		println(n)
		k := if n > 1 { b.id(n) } else { 0 }
		println(k)
		println(b.arr(n).map(it + 1))
		s := b.arr(n).map(b.id(n) + it)
		println(s)
		return b.id(n)
	}
	return f()!
}
fn main() { println(run()!) }
