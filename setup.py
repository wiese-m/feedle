from Cython.Build import cythonize
from setuptools import Extension, setup

extensions = [
    Extension(
        name="feedle.model._trade",
        sources=["src/feedle/model/_trade.pyx"],
    ),
    Extension(
        name="feedle.parser._base",
        sources=["src/feedle/parser/_base.pyx"],
    ),
    Extension(
        name="feedle.parser._binance",
        sources=["src/feedle/parser/_binance.pyx"],
    ),
    Extension(
        name="feedle._listener",
        sources=["src/feedle/_listener.pyx"],
    ),
]

setup(
    ext_modules=cythonize(extensions, show_all_warnings=True, language_level="3"),
)
