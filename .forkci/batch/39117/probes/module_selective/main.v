import geo
import geo { Jobs }

fn main() {
	queue := Jobs{cap: 2}
	queue <- geo.Job{1, 'one'}
	x := <-queue
	println(x.name)
	println(geo.capacity(queue))
	println(geo.capacity(geo.make(3)))
}
