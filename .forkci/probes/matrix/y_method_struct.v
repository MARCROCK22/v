module main

fn (item &Item) y_getter() fn () int {
	name := item.name
	return fn [name] () int {
		return name.len
	}
}

fn case_y_method_struct(round int) {
	item := Item{'n${round}', []}
	f := item.y_getter()
	check(f() == 2, 1)
	check(item.name == 'n${round}', 1)
}
