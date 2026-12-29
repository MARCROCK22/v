module main

struct Qst {
mut:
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





struct H {
	f ?[]int
}

fn plain(x ?[]int) string {
	return if v := x { 'some ' + '${v}' } else { 'none' }
}

fn (b Box) plain(x ?[]int) string {
	return plain(x)
}

fn val(v []int) string {
	return '${v}'
}






struct Hn {
	f []int
}

fn gshow[T](x T) string {
	return '${T.name}:${x}'
}







fn (b Box) val(x []int) string {
	return val(x)
}
fn par(mut o ?[]int) {
f := fn [mut o] () {
if o != none {
println(val(o))
o = [3]
println(plain(o))
if o != none {
println(gshow(o))
}
}
}
f()
}
fn first() {
mut o := ?[]int([1, 2])
if o != none {
println(val(o))
o = [3]
println(plain(o))
if o != none {
println(gshow(o))
}
}
}

fn second() {
mut o := ?[]int([1, 2])
par(mut o)
}

fn main() {
first()
println('----')
second()
}
