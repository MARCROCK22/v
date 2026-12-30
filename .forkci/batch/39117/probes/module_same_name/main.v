import geo

type Jobs = chan u8

fn main() {
	queue := Jobs{cap: 1}
	queue <- 200
	x := <-queue
	println(x)
	other := geo.Jobs{cap: 1}
	other <- geo.Job{2, 'two'}
	y := <-other
	println(y.name)
}
