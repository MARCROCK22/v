fn first() int {
	return 3
}

struct Box {
	n int = first()
}

struct Item {
	first int
}

fn main() {
	first := 7
	item := Item{first: first}
	println(item.first)
	println('${item.first} ${Box{}.n}')
	mut names := map[string]int{}
	{
		first_name := 'a'
		names[first_name] = 1
	}
	println(names)
	if true {
		mut first_map := names.clone()
		first_map['b'] = 2
		println(names.len)
	}
}
