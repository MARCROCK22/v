type Id = int
type Txt = string
type Ids = []int
type Num = int | string
type NumA = Num
struct Holder[T] { value T }
fn (h Holder[T]) get() T { return h.value }
fn (h Holder[T]) eq_t[U](u U) string { $if U is T { return 'same' } $else { return 'other' } }
fn enc[U](u U) string {
	$if U is int { return 'int' } $else $if U is string { return 'string' } $else $if U is $array { return 'array' } $else $if U is $sumtype { return 'sum' } $else $if U is $alias { return 'alias' } $else { return 'else' }
}
fn enc2[U](u U) string {
	$if U is $int { return 'anyint' } $else $if U is $string { return 'anystring' } $else $if U is $array { return 'array' } $else { return 'else' }
}
fn enc3[U](u U) string { $if U is $alias { $if U.unaliased_typ is int { return 'alias of int' } $else { return 'alias of other' } } $else { return 'no alias' } }
fn sz[U](u U) int { return sizeof(U) }
fn main() {
	a := Holder[Id]{1} b := Holder[Txt]{'x'} c := Holder[Ids]{[1]} d := Holder[NumA]{Num(1)} i := Holder[int]{1}
	println(enc(a.get())) println(enc(a.value)) println(enc(Id(1)))
	println(enc(b.get())) println(enc(b.value)) println(enc(Txt('x')))
	println(enc(c.get())) println(enc(c.value)) println(enc(d.get())) println(enc(d.value))
	println(enc2(a.get())) println(enc2(b.get())) println(enc2(c.get())) println(enc2(a.value))
	println(enc3(a.get())) println(enc3(b.get())) println(enc3(i.get()))
	println(a.eq_t(a.value)) println(a.eq_t(a.get())) println(a.eq_t(1)) println(i.eq_t(i.get())) println(i.eq_t(Id(1)))
	println(sz(a.get())) println(sz(b.get()))
}
