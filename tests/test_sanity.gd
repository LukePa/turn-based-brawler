extends GutTest
## Sanity check: proves GUT is installed and can find and run tests.


func test_addition_works() -> void:
	var result: int = 2 + 2
	assert_eq(result, 4, "2 + 2 should equal 4")
