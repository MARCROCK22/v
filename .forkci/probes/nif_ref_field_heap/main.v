module main

struct Qst {
	x int
}

fn (q Qst) get() int {
	return q.x
}

interface Ifc {
	get() int
}

type Sum = int | string
type Id = int
type Fun = fn () int

enum Enm {
	a
	b
}

struct Box {}

fn seven() int {
	return 7
}

fn eight() int {
	return 8
}

fn ss(v Sum) string {
	return match v {
		int { 'i${v}' }
		string { 's${v}' }
	}
}

fn keep(_ voidptr) {}

struct H {
	f ?&Qst
}

fn plain(x ?&Qst) string {
	return if v := x { 'some ' + '${v.x}' } else { 'none' }
}

fn (b Box) plain(x ?&Qst) string {
	return plain(x)
}

fn val(v &Qst) string {
	return '${v.x}'
}

fn gopt[T](x ?T) string {
	return if _ := x { 'some ${T.name}' } else { 'none ${T.name}' }
}

fn gany[T](_ T) string {
	return T.name
}

fn many(xs ...?&Qst) string {
	return '${xs.len}' + plain(xs[0]) + plain(xs[xs.len - 1])
}

fn change(mut x ?&Qst) {
	x = &Qst{
x: 6
}
}

fn back(x ?&Qst) ?&Qst {
	return x
}

struct Hn {
	f &Qst
}

fn gshow[T](x T) string {
	return '${T.name}:' + val(x)
}

fn gsame[T](x T) T {
	return x
}

fn gelems[T](x []T) string {
	return '${T.name}:${x.len}' + val(x[0])
}

fn gtwo[T, U](x T, y U) string {
	return '${T.name},${U.name}:' + val(x) + y
}

fn (b Box) mshow[T](x T) string {
	return '${T.name}:' + val(x)
}

fn (b Box) val(x &Qst) string {
	return val(x)
}
fn first() {
mut o := ?&Qst(&Qst{
x: 5
})
if o != none {
h := Hn{
f: o
}
println(val(h.f))
}
}

fn second() {
mut o := ?&Qst(&Qst{
x: 5
})
mut ps := []voidptr{}
ps << &o
keep(ps[0])
if o != none {
h := Hn{
f: o
}
println(val(h.f))
}
}

fn main() {
first()
println('----')
second()
}
