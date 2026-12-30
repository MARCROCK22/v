import tools

fn main() {
	tools.run()
	mut c := tools.Pos{}
	tools.count(mut c)
	println(tools.count(mut c))
}
