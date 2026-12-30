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
	f ?&Qst
}

fn plain(x ?&Qst) string {
	return if v := x { 'some ' + '${v.x}' } else { 'none' }
}

fn (b Box) plain(x ?&Qst) string {
	return plain(x)
}





fn first() {
mut o := ?&Qst(&Qst{
x: 5
})
mut a := []?&Qst{}
a << o
println(plain(a[0]))
}

fn second() {
mut arr := [?&Qst(&Qst{
x: 5
})]
for mut o in arr {
mut a := []?&Qst{}
a << o
println(plain(a[0]))
}
}

fn main() {
first()
println('----')
second()
}
