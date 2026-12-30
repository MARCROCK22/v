import boxes

struct Local {
	size int
	name string
}

fn make(sizes Local, more int) boxes.Box {
	total := more + sizes.size
	if total > 0 {
		return boxes.Box{}
	}
	return boxes.Box{
		n: 0
	}
}

fn main() {
	b := make(Local{ size: 99 }, 7)
	println('${b.n} ${b.m} ${b.s} ${b.o}')
}
