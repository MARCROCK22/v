import alias_same_name

type IntArray = []int

fn test_alias_array_method() {
	mut arr := IntArray([0, 1, 2, 3])
	res := arr.filter(it > 0)
	assert res == IntArray([1, 2, 3])

	assert arr.first() == 0
	assert arr.last() == 3
	arr.pop()
	assert arr == IntArray([0, 1, 2])

	arr2 := arr.map(it)
	assert arr2 == [0, 1, 2]

	assert arr.any(it > 0)
	assert !arr.all(it > 0)

	arr.sort(a > b)
	assert arr == IntArray([2, 1, 0])
	arr.sort()
	assert arr == IntArray([0, 1, 2])

	assert arr.contains(1)
}

type Words = []string
type NestedInts = IntArray

struct Item {
	size int
}

type Items = []Item

// The results have the type of the elements inside an expression too, not the erased type of
// the builtin method (`voidptr`, `array`). An `assert` does not check that: a function does.
fn last_plus_one(items &IntArray) int {
	return items.last() + 1
}

fn first_twice(items IntArray) int {
	return items.first() * 2
}

fn popped_plus_one(mut items IntArray) int {
	return items.pop() + 1
}

fn left_popped_plus_one(mut items IntArray) int {
	return items.pop_left() + 1
}

fn cloned_plus_one(items IntArray) int {
	return items.clone()[0] + 1
}

fn reversed_plus_one(items IntArray) int {
	return items.reverse()[0] + 1
}

fn filtered_plus_one(items IntArray) int {
	return items.filter(it > 5)[0] + 1
}

fn nested_sum(items NestedInts) int {
	return items.last() + items.first()
}

fn joined_ends(words Words) string {
	return words.last() + words.first()
}

fn last_size_plus_one(items Items) int {
	return items.last().size + 1
}

fn test_alias_array_method_results_in_expressions() {
	mut arr := IntArray([4, 5, 6, 7])
	assert last_plus_one(&arr) == 8
	assert first_twice(arr) == 8
	assert cloned_plus_one(arr) == 5
	assert reversed_plus_one(arr) == 8
	assert filtered_plus_one(arr) == 7
	assert popped_plus_one(mut arr) == 8
	assert left_popped_plus_one(mut arr) == 5
	assert arr == IntArray([5, 6])
	assert nested_sum(NestedInts([1, 2])) == 3
	assert joined_ends(Words(['a', 'b'])) == 'ba'
	assert last_size_plus_one(Items([Item{3}, Item{4}])) == 5
}

type Ints = []int

// `alias_same_name.Ints` has its own `last()`, which returns a `string`.
fn last_of_same_name(items Ints) int {
	return items.last() + 1
}

fn test_alias_with_the_name_of_an_alias_in_another_module() {
	assert last_of_same_name(Ints([1, 2])) == 3
	assert alias_same_name.make_ints().last() + '!' == 'last of 2!'
}
