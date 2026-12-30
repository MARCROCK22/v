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





fn run[T](zz T) {
mut o := zz
f := fn [mut o] () {
o = 4
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?int(3)
if v := o {
println('some ' + '${v}')
}
}
f()
}
fn first() {
mut o := ?int(3)
o = 4
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?int(3)
if v := o {
println('some ' + '${v}')
}
}

fn second() {
run(?int(3))
}

fn main() {
first()
println('----')
second()
}
