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
	f ?int
}

fn plain(x ?int) string {
	return if v := x { 'some ' + '${v}' } else { 'none' }
}

fn (b Box) plain(x ?int) string {
	return plain(x)
}

fn val(v int) string {
	return '${v}'
}

fn gopt[T](x ?T) string {
	return if _ := x { 'some ${T.name}' } else { 'none ${T.name}' }
}

fn gany[T](_ T) string {
	return T.name
}

fn many(xs ...?int) string {
	return '${xs.len}' + plain(xs[0]) + plain(xs[xs.len - 1])
}

fn change(mut x ?int) {
	x = 4
}

fn back(x ?int) ?int {
	return x
}

struct Hn {
	f int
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

fn (b Box) val(x int) string {
	return val(x)
}
fn first() {
mut o := ?int(3)
if o != none {
g := fn [o] () string {
return if v := o { val(v) } else { 'none' }
}
println(g())
}
}

fn second() {
mut o := ?int(3)
f := fn [mut o] () {
g := fn [mut o] () {
if o != none {
g := fn [o] () string {
return if v := o { val(v) } else { 'none' }
}
println(g())
}
}
g()
}
f()
}

fn main() {
first()
println('----')
second()
}
