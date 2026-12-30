module main

fn channel_f(round int) {
	text := 'r${round}'
	ch := chan string{cap: 3}
	for _ in 0 .. 3 {
		cb := fn [text, ch] () {
			ch <- text
		}
		cb()
	}
	for _ in 0 .. 3 {
		got := <-ch
		check(got == text, 1)
	}
}

fn case_channel(round int) {
	channel_f(round)
}
