import jobs

struct Item {
	n int
}

fn own() []Item {
	return [Item{1}]
}

fn start_own() thread []Item {
	return spawn own()
}

fn main() {
	a := jobs.start_items()
	println(a.wait()[0].name)
	b := jobs.start_table()
	println(b.wait()['a'].name)
	c := jobs.new_job()
	println(c.wait())
	d := start_own()
	println(d.wait()[0].n)
	e := spawn jobs.items()
	println(e.wait().len)
}
