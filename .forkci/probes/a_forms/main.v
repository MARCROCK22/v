module main

import m


fn main() {
	println((m).size + 1)
	println(-(m).size)
	println('${(m).size}')
	println([(m).size, 1])
	if (m).size == 4 { println('eq') }
	println((m).items[1])
	println((m).items.len)
	println((m).conf.n)
	println((m).conf.sub.x)
	for x in (m).items { println(x) }
	println((m).items.map(it * 2))
	println(match 4 { (m).size { 'four' } else { 'no' } })
	c := &(m).conf
	println(c.n)
	println((m).conf.total())
	println(2 in (m).items)
	println((m).items[(m).size - 3..])
	
}
