# 🤖 Chapter 9: Testing Your AI Code

```
Here is my model and training code: [PASTE CODE]

Generate pytest test suite:
- conftest.py: fixtures for small model, dummy batches, device, tmp checkpoint
- test_model.py: shapes (parametrized 1/4/16), gradient flow, softmax sums to 1,
  checkpoint roundtrip
- test_training.py: single-batch overfit (@slow), loss decreases in 5 steps
- test_data.py: loader shapes, types, value ranges

All tests except @slow must run in <1 second on CPU.
```
