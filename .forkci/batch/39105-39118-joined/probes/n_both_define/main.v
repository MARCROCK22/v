module main

import re
import other

const limit = 1
const word = 'main'
const nums = [7]

struct E {
	other.D
	z int = limit
}

struct F {
	limit int
	b     bool
}

fn main() {
	println(re.use())
	println('${limit} ${word} ${nums} ${nums[0]}')
	d := other.D{}
	println('${d.n} ${d.s} ${d.a} ${d.l} ${d.k}')
	e := E{}
	println('${e.n} ${e.s} ${e.a} ${e.l} ${e.k} ${e.z}')
	println(other.sum)
	println(other.table)
	println(other.gen(1))
	println(other.gen('s'))
	println(other.fields[F]())
	println(other.opt())
	println(other.opt(n: limit))
	println(other.Box[int]{}.get())
	println(other.arr())
}
