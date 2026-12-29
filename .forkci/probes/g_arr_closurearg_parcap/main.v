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

fn show[T](x T) string {
	return '${T.name}:${x}'
}

fn same[T](x T) T {
	return x
}

fn elems[T](x []T) string {
	return '${T.name}:${x}'
}

fn ofmap[K, V](m map[K]V) string {
	return '${K.name},${V.name}:${m}'
}

fn opt[T](x ?T) string {
	return T.name
}

fn ref[T](x &T) string {
	return T.name
}

fn two[T, U](x T, y U) string {
	return '${T.name},${U.name}:${x},${y}'
}

fn list[T](x ...T) string {
	return '${T.name}:${x}'
}

struct Pair[T] {
	v T
}

fn pair[T](p Pair[T]) string {
	return T.name
}

fn (b Box) show[T](x T) string {
	return '${T.name}:${x}'
}

fn (b Box) elems[T](x []T) string {
	return '${T.name}:${x}'
}

fn (b Box) two[T, U](x T, y U) string {
	return '${T.name},${U.name}:${x},${y}'
}

struct Hold[T] {
	h T
}

fn (h Hold[T]) both[U](y U) string {
	return '${T.name},${U.name}:${y}'
}
fn par(mut o []int) {
f := fn [mut o] () {
g := fn [o] () string {
return show(o)
}
println(g())
}
f()
}
fn first() {
mut o := [1, 2]
g := fn [o] () string {
return show(o)
}
println(g())
}

fn second() {
mut o := [1, 2]
par(mut o)
}

fn main() {
first()
println('----')
second()
}
