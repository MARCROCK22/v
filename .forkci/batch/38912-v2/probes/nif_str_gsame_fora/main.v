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



fn val(v string) string {
	return '${v}'
}





struct Hn {
	f string
}


fn gsame[T](x T) T {
	return x
}






fn (b Box) val(x string) string {
	return val(x)
}
fn first() {
mut o := ?string('ab')
if o != none {
println(val(gsame(o)))
}
}

fn second() {
mut arr := [?string('ab')]
for mut o in arr {
if o != none {
println(val(gsame(o)))
}
}
}

fn main() {
first()
println('----')
second()
}
