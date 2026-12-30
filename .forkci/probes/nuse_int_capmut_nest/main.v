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
	f ?int
}

fn plain(x ?int) string {
	return if v := x { 'some ' + '${v}' } else { 'none' }
}

fn (b Box) plain(x ?int) string {
	return plain(x)
}






struct Hn {
	f int
}

fn gshow[T](x T) string {
	return '${T.name}:${x}'
}







fn first() {
mut o := ?int(3)
if o != none {
g := fn [mut o] () string {
if o != none {
return gshow(o)
}
return plain(o)
}
println(g())
}
}

fn second() {
mut o := ?int(3)
f := fn [mut o] () {
g := fn [mut o] () {
if o != none {
g := fn [mut o] () string {
if o != none {
return gshow(o)
}
return plain(o)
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
