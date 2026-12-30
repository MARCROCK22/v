module main

fn (it Item) receiver_f() int {
	a := fn [it] () int {
		return it.name.len
	}
	b := fn [it] () int {
		return it.tags.len
	}
	return a() + b()
}

fn case_receiver(round int) {
	it := Item{
		name: 'r${round}'
		tags: ['a']
	}
	check(it.receiver_f() == 3, 1)
	check(it.receiver_f() == 3, 2)
	check(it.name.len == 2, 3)
}
