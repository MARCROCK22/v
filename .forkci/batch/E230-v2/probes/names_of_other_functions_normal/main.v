struct Limits {
mut:
	size  int
	sides []int
}

fn show(item &Limits) {
	index := item.size
	mut time := 0
	for read in 0 .. 3 {
		write := read + index
		if write > 5 {
			exit := write * 2
			time += exit
		} else {
			exit := 'text'
			time += exit.len
		}
		time += read
	}
	println(index + time)
	write := 'end'
	println(write)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
