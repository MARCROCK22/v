module main

import a

fn main() {
	println(a.to_upper())
	mut words := ['b', 'C', 'a']
	words.sort(a < b)
	println(words)
	println(words.sorted(a.len < b.len).len)
	println(words.sorted(a > b))
}
