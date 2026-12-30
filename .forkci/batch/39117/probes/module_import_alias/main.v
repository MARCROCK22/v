import geo as g

fn main() {
	queue := g.Jobs{cap: 2}
	queue <- g.Job{1, 'one'}
	x := <-queue
	println(x.name)
	println(g.capacity(queue))
	println(g.capacity(g.make(3)))
}
