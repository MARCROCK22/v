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








}

struct Hn {
	f Qst
}

fn gshow[T](x T) string {
	return '${T.name}:${x}'
}







fn first() {
mut o := ?Qst(Qst{
x: 5
})
o = none
if o != none {
println(gshow(o))
} else {
println(3)
}
}

fn second() {
mut arr := [?Qst(Qst{
x: 5
})]
for mut o in arr {
o = none
if o != none {
println(gshow(o))
} else {
println(3)
}
}
}

fn main() {
first()
println('----')
second()
}
