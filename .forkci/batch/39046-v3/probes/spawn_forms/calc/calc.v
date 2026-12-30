module calc

const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

const work = seven
const send = send_to

fn seven() int {
	return 7
}

fn send_to(c chan int, n int) {
	c <- n
}

pub fn get() string {
	t := spawn work()
	mut threads := []thread int{}
	for i in 0 .. 3 {
		threads << spawn inc(i)
	}
	c := chan int{cap: 1}
	spawn send(c, 4)
	n := <-c
	return '${t.wait()} ${threads.wait()} ${n}'
}
