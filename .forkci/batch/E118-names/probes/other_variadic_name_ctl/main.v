import os
import tools

fn unused() string {
	return os.join_path('a', 'b')
}

fn main() {
	tools.run()
	println(tools.zz_act('a', ['b', 'c']))
}
