# Configuration Management

All hyperparameters live in `configs/` as YAML files managed by Hydra.

```bash
# Default training
python -m src.training.train

# Override from CLI
python -m src.training.train training.lr=0.0001

# Switch model
python -m src.training.train model=vit_base
```

See Chapter 7 in the book for full details.
