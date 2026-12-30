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

const r = Reader(File{chan int{cap: 1}})

fn main() {
	println(r.read())
}
