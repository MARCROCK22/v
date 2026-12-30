import api

const mine = &api.Impl{
	n: 99
}

fn main() {
	println(mine.value())
	println(api.read(mine))
	println(api.current())
}
