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
	f ?string
}

fn plain(x ?string) string {
	return if v := x { 'some ' + '${v}' } else { 'none' }
}

fn (b Box) plain(x ?string) string {
	return plain(x)
}






struct Hn {
	f string
}

fn gshow[T](x T) string {
	return '${T.name}:${x}'
}







fn first() {
mut o := ?string('ab')
p := 'cd'
o = p
println(plain(o))
if o != none {
println(gshow(o))
}
}

fn second() {
mut o := ?string('ab')
f := fn [mut o] () {
p := 'cd'
o = p
println(plain(o))
if o != none {
println(gshow(o))
}
}
f()
}

fn main() {
first()
println('----')
second()
}
