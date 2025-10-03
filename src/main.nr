// Example 1: Basic arithmetic and comparisons
fn main(x: Field, y: pub Field) {
    assert(x != y);
}

// Example 2: Simple addition circuit
fn add_circuit(a: Field, b: Field, sum: Field) {
    assert(a + b == sum);
}

// Example 3: Range check (proving a number is within bounds)
// Note: Field elements can't be compared directly, so we use u32
fn range_check(secret: u32, max: u32) {
    assert(secret < max);
}

// Example 4: Conditionals
fn conditional_circuit(flag: bool, x: Field, result: Field) {
    if flag {
        assert(result == x * 2);
    } else {
        assert(result == x + 10);
    }
}

// Example 5: Working with arrays
fn array_sum(arr: [Field; 3], sum: Field) {
    let mut total = 0;
    for i in 0..3 {
        total += arr[i];
    }
    assert(total == sum);
}

// Example 6: Simple hash (Pedersen hash)
use std::hash::pedersen_hash;
fn hash_preimage(preimage: Field, hash: Field) {
    let computed_hash = pedersen_hash([preimage]);
    assert(computed_hash == hash);
}

#[test]
fn test_main() {
    main(1, 2);
}

#[test]
fn test_add() {
    add_circuit(5, 7, 12);
}

#[test]
fn test_range() {
    range_check(42, 100);
}

#[test]
fn test_conditional() {
    conditional_circuit(true, 5, 10);  // 5 * 2 = 10
    conditional_circuit(false, 5, 15); // 5 + 10 = 15
}

#[test]
fn test_array() {
    array_sum([1, 2, 3], 6);
}

#[test]
fn test_hash() {
    let preimage = 123;
    let hash = pedersen_hash([preimage]);
    hash_preimage(preimage, hash);
}
