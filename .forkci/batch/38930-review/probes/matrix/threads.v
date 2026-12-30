module main

fn threads_f(round int) {
	text := 'r${round}'
	mut ts := []thread int{}
	for i in 0 .. 3 {
		ts << spawn fn [text, i] () int {
			return text.len + i
		}()
	}
	r := ts.wait()
	check(r == [2, 3, 4], 1)
	check(text.len == 2, 2)
}

fn case_threads(round int) {
	threads_f(round)
}
