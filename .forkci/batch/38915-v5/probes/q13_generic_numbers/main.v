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

fn same[U](u U) U {
	return u
}

fn g_map[T](h Holder[T], xs []T) string {
	return h.all().map(h.names(it))[0]
}

fn g_filter[T](h Holder[T], xs []T) string {
	return h.all().filter(name(it) == 'Numbers').len.str()
}

fn g_any[T](h Holder[T], xs []T) string {
	return h.all().any(name(it) == 'Numbers').str()
}

fn g_all[T](h Holder[T], xs []T) string {
	return h.all().all(h.names(it) == 'Numbers,Numbers').str()
}

fn g_count[T](h Holder[T], xs []T) string {
	return h.all().count(name(it) == 'Numbers').str()
}

fn g_paramf[T](h Holder[T], xs []T) string {
	return xs.filter(name(it) == 'Numbers').len.str()
}

fn g_parama[T](h Holder[T], xs []T) string {
	return xs.any(h.names(it) == 'Numbers,Numbers').str()
}

fn g_paramm[T](h Holder[T], xs []T) string {
	return xs.map(name(it))[0]
}

fn g_nested[T](h Holder[T], xs []T) string {
	return [1].map(h.all().map(name(it))[0])[0]
}

fn g_vals[T](h Holder[T], xs []T) string {
	return h.dict().values().map(name(it))[0]
}

fn g_lit[T](h Holder[T], xs []T) string {
	return h.all().map(name([it]))[0]
}

fn g_two[T](h Holder[T], xs []T) string {
	return h.all().map(two(it, it))[0]
}

fn g_filt2[T](h Holder[T], xs []T) string {
	return h.all().filter(true).map(name(it))[0]
}

fn g_gen[T](h Holder[T], xs []T) string {
	return h.all().map(name(same(it)))[0]
}

fn g_hold[T](h Holder[T], xs []T) string {
	return h.all().map(held(mk(it)))[0]
}

fn main() {
	h := Holder[Numbers]{Numbers([1])}
	xs := [Numbers([1])]
	println('map ' + g_map(h, xs))
	println('filter ' + g_filter(h, xs))
	println('any ' + g_any(h, xs))
	println('all ' + g_all(h, xs))
	println('count ' + g_count(h, xs))
	println('paramf ' + g_paramf(h, xs))
	println('parama ' + g_parama(h, xs))
	println('paramm ' + g_paramm(h, xs))
	println('nested ' + g_nested(h, xs))
	println('vals ' + g_vals(h, xs))
	println('lit ' + g_lit(h, xs))
	println('two ' + g_two(h, xs))
	println('filt2 ' + g_filt2(h, xs))
	println('gen ' + g_gen(h, xs))
	println('hold ' + g_hold(h, xs))
}
