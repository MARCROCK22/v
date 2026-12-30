import lib

const mine = [lib.items[0].map(it.name + '!')]

fn main() {
	println(lib.names)
	println(lib.items[0][1].name)
	println(mine)
}
