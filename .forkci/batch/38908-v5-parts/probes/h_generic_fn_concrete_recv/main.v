type Id = int
struct Holder[T] { value T }
fn (h Holder[T]) names[U](u U) string { return '${T.name},${U.name}' }
fn (h Holder[T]) names2[U, W](u U, w W) string { return '${T.name},${U.name},${W.name}' }
struct S { a int b string c Id }
fn top[X](x X) string {
	h := Holder[string]{'q'}
	k := Holder[X]{x}
	c := fn [h, k] () string { return h.names(Id(1)) + ' ' + k.names(Id(2)) }
	return h.names(Id(1)) + ' ' + h.names(x) + ' ' + h.names2(Id(1), x) + ' ' + h.names2(x, Id(1)) + ' ' + k.names(Id(2)) + ' ' + k.names(true) + ' ' + c()
}
fn fields[X](x X) string {
	h := Holder[bool]{true}
	mut r := []string{}
	$for f in X.fields { r << f.name + ':' + h.names(x.$(f.name)) + ':' + h.names(Id(1)) }
	return r.join(' ')
}
fn main() { println(top(1.5)) println(top('s')) println(top([1])) println(fields(S{1, 'x', 2})) }
