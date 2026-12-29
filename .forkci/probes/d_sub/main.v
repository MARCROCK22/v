module main

import a.sites
import a.shape

fn main() {
	sites.run()
	println(sites.Def{}.n)
	println(sites.Emb{}.n)
	println(shape.size)
}
