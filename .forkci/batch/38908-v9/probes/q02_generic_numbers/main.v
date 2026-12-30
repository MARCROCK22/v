type Id = int
type Number = int
type Score = Number
type Numbers = []int
type Ids = []Id
type Table = map[string]Id

struct Box[T] {
	item T
}

type IntBox = Box[int]
type IdBox = Box[Id]
type IdBox2 = IdBox

struct Holder[T] {
	value T
}

fn (h Holder[T]) get() T {
	return h.value
}

fn (h Holder[T]) all() []T {
	return [h.value]
}

fn (h Holder[T]) opt() ?T {
	return h.value
}

fn (h Holder[T]) res() !T {
	return h.value
}

fn (h &Holder[T]) ref() &T {
	return &h.value
}

fn (h Holder[T]) dict() map[string]T {
	mut m := map[string]T{}
	m['a'] = h.value
	return m
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn name[U](_ U) string {
	return U.name
}

fn (h Holder[T]) both[U, W](_ U, _ W) string {
	return '${T.name},${U.name},${W.name}'
}

fn (h Holder[T]) pair() (T, string) {
	return h.value, 'p'
}

fn two[U, W](_ U, _ W) string {
	return '${U.name},${W.name}'
}

fn item[U](_ []U) string {
	return U.name
}

fn held[U](_ Holder[U]) string {
	return U.name
}

fn take[U](mut n []int, u U) U {
	n << 1
	return u
}

type IdHolder = Holder[Id]
type IdHolder2 = IdHolder
type ScoreHolder = Holder[Score]

fn mk[U](value U) Holder[U] {
	return Holder[U]{value}
}

fn many[U](us ...U) string {
	return '${U.name} ${us.len}'
}

fn g_for[T](h Holder[T]) string {
	mut out := []string{}
	for x in h.all() {
		out << h.names(x)
	}
	return out.join('')
}

fn g_formap[T](h Holder[T]) string {
	mut out := []string{}
	for _, x in h.dict() {
		out << name(x)
	}
	return out.join('')
}

fn g_guard[T](h Holder[T]) string {
	if x := h.opt() {
		return h.names(x)
	}
	return 'none'
}

fn g_mapm[T](h Holder[T]) string {
	return h.all().map(h.names(it)).join('')
}

fn g_mapn[T](h Holder[T]) string {
	return h.all().map(name(it)).join('')
}

fn g_closure[T](h Holder[T]) string {
	f := fn [h] [T] () string {
		return h.names(h.value)
	}
	return f()
}

fn g_var[T](h Holder[T]) string {
	x := h.get()
	y := x
	return h.names(y)
}

fn g_mutvar[T](h Holder[T]) string {
	mut a := h.value
	a = h.get()
	return name(a)
}

fn g_arrvar[T](h Holder[T]) string {
	w := [h.value]
	return name(w)
}

fn g_clonevar[T](h Holder[T]) string {
	w := h.all().clone()
	return name(w[0])
}

fn g_pair[T](h Holder[T]) string {
	b, _ := h.pair()
	return name(b)
}

fn g_refvar[T](h Holder[T]) string {
	r := h.ref()
	return name(*r)
}

fn g_iff[T](h Holder[T]) string {
	return h.names(if h.all().len > 0 { h.value } else { h.get() })
}

fn g_ifor[T](h Holder[T]) string {
	return name(h.opt() or { h.value })
}

fn g_take[T](h Holder[T]) string {
	mut n := []int{}
	return h.names(take(mut n, h.value))
}

fn g_typed[T](h Holder[T]) string {
	return h.names[T](h.value)
}

fn g_two[T](h Holder[T]) string {
	return two(h.value, h.all())
}

fn g_mapit[T](h Holder[T]) string {
	return name(h.all().map(it)[0])
}

fn g_first[T](h Holder[T]) string {
	return name(h.all().first())
}

fn g_slice[T](h Holder[T]) string {
	return item(h.all()[0..1])
}

fn g_dictidx[T](h Holder[T]) string {
	return name(h.dict()['a'])
}

fn g_held[T](h Holder[T]) string {
	return held(h)
}

fn g_heldnew[T](h Holder[T]) string {
	return held(Holder[T]{h.value})
}

fn g_heldinit[T](h Holder[T]) string {
	return held(Holder{
		value: h.value
	})
}

fn g_assoc[T](h Holder[T]) string {
	x := Holder[T]{
		...h
		value: h.get()
	}
	return x.names(x.value)
}

fn g_decl[T](h Holder[T]) string {
	x := h.names(if h.all().len > 0 { h.value } else { h.get() })
	return x
}

fn g_assign[T](h Holder[T]) string {
	mut x := ''
	x = h.names(if h.all().len > 0 { h.value } else { h.get() })
	return x
}

fn g_append[T](h Holder[T]) string {
	mut x := []string{}
	x << h.names(if h.all().len > 0 { h.value } else { h.get() })
	return x[0]
}

fn g_derefcall[T](h Holder[T]) string {
	return name(*h.ref())
}

fn g_mkif[T](h Holder[T]) string {
	x := mk(if h.all().len > 0 { h.value } else { h.get() }).names(h.value)
	return x
}

fn g_many[T](h Holder[T]) string {
	return many(h.value, h.get()) + many(...h.all())
}

fn g_manyif[T](h Holder[T]) string {
	return many(if h.all().len > 0 { h.value } else { h.get() }, h.value)
}

fn g_anym[T](h Holder[T]) string {
	return h.all().any(h.names(it).len > 0).str()
}

fn g_filterm[T](h Holder[T]) string {
	return h.all().filter(name(it) == 'Numbers').len.str()
}

fn g_orm[T](h Holder[T]) string {
	x := h.names(h.opt() or { h.value })
	return x
}

fn main() {
	h := Holder[Numbers]{Numbers([1])}
	println('for ' + g_for(h))
	println('formap ' + g_formap(h))
	println('guard ' + g_guard(h))
	println('mapm ' + g_mapm(h))
	println('mapn ' + g_mapn(h))
	println('closure ' + g_closure(h))
	println('var ' + g_var(h))
	println('mutvar ' + g_mutvar(h))
	println('arrvar ' + g_arrvar(h))
	println('clonevar ' + g_clonevar(h))
	println('pair ' + g_pair(h))
	println('refvar ' + g_refvar(h))
	println('iff ' + g_iff(h))
	println('ifor ' + g_ifor(h))
	println('take ' + g_take(h))
	println('typed ' + g_typed(h))
	println('two ' + g_two(h))
	println('mapit ' + g_mapit(h))
	println('first ' + g_first(h))
	println('slice ' + g_slice(h))
	println('dictidx ' + g_dictidx(h))
	println('held ' + g_held(h))
	println('heldnew ' + g_heldnew(h))
	println('heldinit ' + g_heldinit(h))
	println('assoc ' + g_assoc(h))
	println('decl ' + g_decl(h))
	println('assign ' + g_assign(h))
	println('append ' + g_append(h))
	println('derefcall ' + g_derefcall(h))
	println('mkif ' + g_mkif(h))
	println('many ' + g_many(h))
	println('manyif ' + g_manyif(h))
	println('anym ' + g_anym(h))
	println('filterm ' + g_filterm(h))
	println('orm ' + g_orm(h))
}
