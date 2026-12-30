module main

import user

__global words = ['g', 'h']

struct Holder {
mut:
	items []int
}

fn (items Holder) first() int {
	return items.items.first()
}

fn param(items []int) []int {
	return items.clone()
}

fn gen[T](items []T) []T {
	return items.reverse()
}

fn main() {
	println(user.run())
	items := [1, 2, 3]
	println(items.clone())
	println(items.first())
	println(param(items))
	println(gen(items))
	println(gen(['a', 'b']))
	println(Holder{ items: [5] }.first())
	f := fn [items] () int {
		return items.last()
	}
	println(f())
	for items2 in [items] {
		println(items2.reverse())
	}
	println(words.clone())
	println(words.join('+'))
}
