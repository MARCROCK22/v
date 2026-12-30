struct Box {
	q chan int
}

type Any = Box | int

const v = Any(Box{chan int{cap: 5}})

fn main() {
	if v is Box {
		println(v.q.cap)
	}
}
