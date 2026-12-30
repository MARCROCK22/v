type Id = u8
type Jobs = chan Id

fn main() {
	jobs := Jobs{cap: 2}
	jobs <- Id(200)
	jobs <- Id(3)
	x := <-jobs
	y := <-jobs
	println(int(x) + int(y))
}
