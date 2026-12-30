module main


fn case_x_spawned(round int) {
	text := 'r${round}'
	mut hs := []thread int{}
	for _ in 0 .. 3 {
		hs << spawn fn [text] () int {
			return text.len
		}()
	}
	mut n := 0
	for h in hs {
		n += h.wait()
	}
	check(n == 6 && text == 'r${round}', 1)
}
