struct In {
	q chan int
	n u8
}

struct Out {
	a In
	b [2]In
}

const o = Out{
	a: In{
		q: chan int{cap: 1}
	}
	b: [In{chan int{cap: 2}, 1}, In{chan int{cap: 3}, 2}]!
}

fn main() {
	println(o.a.q.cap)
	println(o.b[0].q.cap)
	println(o.b[1].q.cap)
}
