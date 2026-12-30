import x.json2
import use

struct P {
	name string
	list []int
}

fn main() {
	p := json2.decode[P]('{"name":"n","list":[1,2]}')!
	any := json2.decode[json2.Any]('{"a":3}')!
	value := any.as_map()["a"] or { json2.Any(0) }
	println("${p.name} ${p.list} ${value.int()} ${json2.encode(p)} ${use.number()}")
}
