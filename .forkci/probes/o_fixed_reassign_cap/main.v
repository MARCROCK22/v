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
	f ?[2]int
}

fn plain(x ?[2]int) string {
	return if v := x { 'some ' + '${v}' } else { 'none' }
}

fn (b Box) plain(x ?[2]int) string {
	return plain(x)
}





fn first() {
mut o := ?[2]int([1, 2]!)
o = [3, 4]!
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?[2]int([1, 2]!)
if v := o {
println('some ' + '${v}')
}
}

fn second() {
mut o := ?[2]int([1, 2]!)
f := fn [mut o] () {
o = [3, 4]!
println(plain(o))
o = none
println(plain(o))
if _ := o {
println('some')
} else {
println('none')
}
o = ?[2]int([1, 2]!)
if v := o {
println('some ' + '${v}')
}
}
f()
}

fn main() {
first()
println('----')
second()
}
