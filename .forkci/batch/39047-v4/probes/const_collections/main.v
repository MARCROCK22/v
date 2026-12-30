const list = $zero([]int)
const table = $zero(map[string]int)
const option = $zero(?int)

fn main() {
	println(list.len)
	println(table.len)
	println(option == none)
}
