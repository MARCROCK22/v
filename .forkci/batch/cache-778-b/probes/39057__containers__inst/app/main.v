import left
import right

type Any = []left.Item | []right.Item | map[string]left.Item | map[string]right.Item

fn show(a Any) string {
	return match a {
		[]left.Item { 'left list ${a.len}' }
		[]right.Item { 'right list ${a.len}' }
		map[string]left.Item { 'left map ${a.len}' }
		map[string]right.Item { 'right map ${a.len}' }
	}
}

fn main() {
	println(show([left.Item{}]))
	println(show([right.Item{}, right.Item{}]))
	println(show({
		'x': left.Item{}
	}))
	println(show({
		'x': right.Item{}
	}))
}
