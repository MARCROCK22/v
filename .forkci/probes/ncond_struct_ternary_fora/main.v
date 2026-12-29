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
s := if o != none { gshow(o) } else { 'none' }
println(s)
}

fn second() {
mut arr := [?Qst(Qst{
x: 5
})]
for mut o in arr {
s := if o != none { gshow(o) } else { 'none' }
println(s)
}
}

fn main() {
first()
println('----')
second()
}
