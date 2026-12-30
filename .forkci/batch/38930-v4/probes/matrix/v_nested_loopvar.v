module main

fn case_v_nested_loopvar(round int) {
	list := ['a${round}', 'b${round}']
	mut inner := []fn () int{}
	for text in list {
		outer := fn [text] () fn () int {
			return fn [text] () int {
				return text.len
			}
		}
		inner << outer()
	}
	for cb in inner {
		check(cb() == 2, 1)
	}
	check(list[1] == 'b${round}', 2)
}
