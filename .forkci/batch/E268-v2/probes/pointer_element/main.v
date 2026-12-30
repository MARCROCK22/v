import geo
import shop

fn main() {
	worker := geo.Worker{}
	jobs := worker.jobs
	jobs <- &geo.Job{ id: 5 }
	job := <-jobs
	println(job.id)
	println(jobs.cap)
	println(shop.capacity(shop.Desk{}.jobs))
}
