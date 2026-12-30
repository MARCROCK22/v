type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) get() T { return h.value }
fn (h Holder[T]) opt[U](u U) ?U { return u }
fn (h Holder[T]) res[U](u U) !U { return u }
fn (h Holder[T]) id[U](u U) U { return u }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}' }
fn (h Holder[T]) pair[U](u U) (T, U) { return h.value, u }
fn Holder.make[U](u U) Holder[U] { return Holder[U]{u} }
fn mk[U](u U) Holder[U] { return Holder[U]{u} }
fn opt[U](u U) ?U { return u }
fn res[U](u U) !U { return u }
fn id[U](u U) U { return u }
fn name[U](u U) string { return U.name }
fn held[U](h Holder[U]) string { return U.name }
fn fnv[U](u U) fn (U) U { return fn [U](x U) U { return x } }
fn pair[U](u U) (U, U) { return u, u }
fn run() !string {
	g := Holder[string]{'q'}
	h := Holder[Id]{1}
	mut s := name(g.res(g.res(Id(1))!)!) + ' ' + g.names(g.res(g.id(Id(1)))!) + ' ' + name(res(res(h.get())!)!)
	s += ' ' + g.names(res(h.get())!) + ' ' + h.names(h.res(h.res(h.value)!)!)
	return s
}
fn run2() ?string {
	g := Holder[string]{'q'}
	h := Holder[Id]{1}
	return name(g.opt(g.opt(Id(1))?)?) + ' ' + name(opt(opt(h.get())?)?) + ' ' + h.names(h.opt(h.opt(h.value)?)?)
}
fn main() {
	g := Holder[string]{'q'}
	h := Holder[Id]{1}
	println(run() or { 'err' })
	println(run2() or { 'none' })
	println(name(g.opt(g.opt(Id(1)) or { 2 }) or { 3 }))
	println(h.names(h.opt(h.value) or { Id(2) }))
	a, b := g.pair(h.get())
	println(name(a) + ' ' + name(b) + ' ' + g.names(b))
	c, d := pair(h.get())
	println(name(c) + ' ' + name(d) + ' ' + g.names(d))
	println(held(Holder.make(h.value)) + ' ' + held(Holder.make(h.get())) + ' ' + held(Holder.make(Id(1))) + ' ' + held(mk(h.get())) + ' ' + held(mk(mk(h.get()).get())))
	println(mk(h.get()).names(mk(Id(2)).value) + ' ' + Holder.make(h.get()).names('x'))
}
