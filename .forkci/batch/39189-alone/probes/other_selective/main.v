import calc { inc }

fn main() {
	t := spawn inc(1)
	println(t.wait())
}
