const item = $zero(Item)

struct Item {
	name string = make_name()
	list []int  = [1, 2]
}

fn make_name() string {
	return 'made'
}

fn main() {
	println(item.name)
	println(item.list)
}
