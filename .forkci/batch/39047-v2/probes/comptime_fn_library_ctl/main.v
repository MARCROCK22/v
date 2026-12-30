import json2

struct Item {
	id   int
	tags []string
}

type Value = ?int | Item | []int | map[string]int | string

comptime fn twice(x int) int {
	return x * 2
}

const doubled = twice(21)

fn main() {
	println(doubled)
	println(json2.encode(Item{ id: 7, tags: ['a'] }))
	any := json2.decode[json2.Any]('{"a":[1,"x",null,true]}') or { panic(err) }
	println(any.str())
	value := json2.decode[Value]('[1,2]') or { panic(err) }
	println(value)
}
