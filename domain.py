def evaluate(on_hand, reorder_point):
    if on_hand < 0 or reorder_point < 0:
        raise ValueError("Quantities cannot be negative")
    return "low" if on_hand < reorder_point else "normal"
