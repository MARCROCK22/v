import runners

struct Task {}

fn (t Task) run(o runners.Options) string {
	return o.text
}

fn main() {
	r := runners.Runner(Task{})
	println(r.run())
}
