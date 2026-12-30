module main

fn x_param_mut_use(mut item Item) {
	for _ in 0 .. 3 {
		name := 'p${item.name}'
		cb := fn [name] () int {
			return name.len
		}
		check(cb() == 3, 1)
		check(name.len == 3, 1)
	}
}

fn case_x_param_mut(round int) {
	mut item := Item{'n${round}', []}
	x_param_mut_use(mut item)
	check(item.name == 'n${round}', 1)
}
