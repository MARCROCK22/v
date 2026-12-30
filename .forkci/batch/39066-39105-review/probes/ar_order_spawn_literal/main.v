const first = take()
const items = [1, 2, 3]

fn take() int {
	t := spawn fn () int {
		return items.len
	}()
	return t.wait()
}

fn main() {
	println(first)
}
