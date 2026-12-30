type Name = string
type Names = []Name
type Items = []int
type Grid = []Items

fn (n Name) loud() string {
	return n.to_upper()
}

fn main() {
	names := Names([Name('a'), Name('b')])
	println(names.last().loud() + '!')
	grid := Grid([Items([1, 2]), Items([3, 4])])
	println(grid.last().last() + 1)
	println(grid.first().reverse()[0] + 1)
	println(grid.first().clone().len + 1)
}
