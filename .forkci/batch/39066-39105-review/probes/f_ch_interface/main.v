interface Reader {
	read() int
}

struct File {
	q chan int
}

fn (f File) read() int {
	f.q <- 6
	return <-f.q
}

fn main() {
	r := Reader(File{chan int{cap: 1}})
	println(r.read())
}
