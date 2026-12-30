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





fn first() {
mut o := ?string('ab')
mut a := []?string{}
a << o
println(plain(a[0]))
}

fn second() {
mut arr := [?string('ab')]
for mut o in arr {
mut a := []?string{}
a << o
println(plain(a[0]))
}
}

fn main() {
first()
println('----')
second()
}
