import jobs

fn main() {
	a := jobs.start_item()
	println(a.wait().name)
	b := jobs.new_job()
	println(b.wait())
}
