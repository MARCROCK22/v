import left as first
import right { Item }

type Both = first.Item | Item
type Reversed = Item | first.Item

fn both_text(b Both) string {
	return match b {
		first.Item { 'left ${b.a}' }
		Item { '${b.name} ${b.b}' }
	}
}

fn reversed_text(r Reversed) string {
	return match r {
		first.Item { 'left ${r.a}' }
		Item { '${r.name} ${r.b}' }
	}
}

fn test_variants_named_through_imports() {
	assert both_text(first.Item{}) == 'left 1'
	assert both_text(Item{}) == 'right 2'
	assert reversed_text(first.Item{}) == 'left 1'
	assert reversed_text(Item{}) == 'right 2'
	x := Both(Item{ b: 3 })
	assert x is Item
	assert x !is first.Item
}
