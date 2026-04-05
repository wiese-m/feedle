from Cython.Build import cythonize
from setuptools import Extension, setup

extensions = [
    Extension(
        name="feedle._trade",
        sources=["src/feedle/_trade.pyx"],
    ),
    Extension(
        name="feedle._listener",
        sources=["src/feedle/_listener.pyx"],
    ),
]

setup(
    ext_modules=cythonize(extensions, show_all_warnings=True, language_level="3"),
)
