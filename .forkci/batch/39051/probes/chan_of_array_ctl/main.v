struct Pipe {
	c chan []string
	m chan map[string]int
}

fn send(c chan []string) {
	c <- ['a', 'b']
}

fn open() chan []string {
	return chan []string{cap: 1}
}

fn main() {
	c := open()
	send(c)
	println(<-c)
	p := Pipe{
		c: open()
		m: chan map[string]int{cap: 1}
	}
	send(p.c)
	println(<-p.c)
	p.m <- {
		'k': 2
	}
	println(<-p.m)
}
