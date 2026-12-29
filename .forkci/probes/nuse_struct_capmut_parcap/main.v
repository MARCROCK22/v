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
	f ?Qst
}

fn plain(x ?Qst) string {
	return if v := x { 'some ' + '${v.x}' } else { 'none' }
}

fn (b Box) plain(x ?Qst) string {
	return plain(x)
}






}

struct Hn {
	f Qst
}

fn gshow[T](x T) string {
	return '${T.name}:${x}'
}







fn par(mut o ?Qst) {
f := fn [mut o] () {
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
f()
}
fn first() {
mut o := ?Qst(Qst{
x: 5
})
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
mut o := ?Qst(Qst{
x: 5
})
par(mut o)
}

fn main() {
first()
println('----')
second()
}
