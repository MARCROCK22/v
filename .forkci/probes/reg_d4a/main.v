type Id = int
type IdH = Holder[Id]
type SH = Holder[string]
struct Holder[T] { value T }
fn (h Holder[T]) names[U](_ U) string { return '${T.name},${U.name}' }
fn (h Holder[T]) pair[U](u U) (T, U) { return h.value, u }
fn (h Holder[T]) back[U](u U) U { return u }
fn (h Holder[T]) both[U](t T, u U) string { return '${T.name},${U.name}:${t},${u}' }
struct Two[A, B] { a A b B }
fn (h Two[A, B]) names[U](_ U) string { return '${A.name},${B.name},${U.name}' }
fn (h Two[A, B]) names2[U, W](_ U, _ W) string { return '${A.name},${B.name},${U.name},${W.name}' }
fn main() {
	mut n := 1
	x := Holder[Id]{ value: 1 }
	s := Holder[string]{ value: 'a' }
	t := Two[Id, string]{1, 'b'}
	t2 := Two[string, Id]{'b', 1}
	println('1 ${x.names('x')} ${x.names(Id(1))} ${s.names(Id(1))}')
	a, b := x.pair('u')
	c, d := s.pair(Id(4))
	println('2 ${a} ${b} ${c} ${d} ${typeof(d).name} ${typeof(s.back(Id(3))).name}')
	println('3 ${x.both(1, 'z')} ${s.both('z', Id(1))}')
	println('4 ${t.names(Id(1))} ${t.names('x')} ${t.names2(Id(1), 1.5)} ${t.names2(1.5, Id(1))}')
	println('5 ${t2.names(Id(1))} ${t2.names('x')} ${t2.names2(Id(1), 1.5)} ${t2.names2(1.5, Id(1))}')
	f := fn [mut n, x, s, t, t2] () {
		println('c1 ${x.names(n)} ${s.names(n)} ${s.back(n)} ${typeof(s.back(n)).name}')
		a, b := x.pair(n)
		println('c2 ${a} ${b} ${typeof(b).name}')
		println('c3 ${x.both(1, n)} ${s.both('z', n)}')
		println('c4 ${t.names(n)} ${t.names2(n, 1.5)} ${t.names2(1.5, n)}')
		println('c5 ${t2.names(n)} ${t2.names2(n, 1.5)} ${t2.names2(1.5, n)}')
	}
	f()
}
