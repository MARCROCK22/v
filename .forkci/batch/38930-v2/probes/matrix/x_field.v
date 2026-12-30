module main


fn case_x_field(round int) {
	item := Item{'n${round}', []}
	name := item.name
	for _ in 0 .. 3 {
		cb := fn [name] () int {
			return name.len
		}
		check(cb() == 2, 1)
	}
}
