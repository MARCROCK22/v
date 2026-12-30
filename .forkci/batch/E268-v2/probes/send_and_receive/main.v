import geo
import shop

fn main() {
	worker := geo.Worker{}
	jobs := worker.jobs
	for i in 0 .. 3 {
		jobs <- geo.Job{ id: i + 1 }
	}
	mut sum := 0
	for _ in 0 .. 3 {
		job := <-jobs
		sum = sum * 10 + job.id
	}
	println(sum)
	println(worker.double(4))
	println(shop.capacity(shop.Desk{}.jobs))
}
