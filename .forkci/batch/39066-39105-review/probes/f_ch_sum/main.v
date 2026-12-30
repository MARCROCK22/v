struct Box {
	q chan int
}

type Any = Box | int

fn main() {
	v := Any(Box{chan int{cap: 5}})
	if v is Box {
		println(v.q.cap)
	}
}
