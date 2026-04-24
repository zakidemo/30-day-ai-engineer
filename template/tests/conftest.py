"""Shared test fixtures."""
import pytest
import torch


@pytest.fixture
def device():
    return torch.device("cuda" if torch.cuda.is_available() else "cpu")


@pytest.fixture
def dummy_batch():
    return {"images": torch.randn(4, 3, 32, 32), "labels": torch.randint(0, 10, (4,))}


@pytest.fixture
def tmp_checkpoint(tmp_path):
    return tmp_path / "checkpoint.pt"
