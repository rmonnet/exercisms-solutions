defmodule ComplexNumbers do
  @typedoc """
  In this module, complex numbers are represented as a tuple-pair containing the real and
  imaginary parts.
  For example, the real number `1` is `{1, 0}`, the imaginary number `i` is `{0, 1}` and
  the complex number `4+3i` is `{4, 3}'.
  """
  @type complex :: {number, number}

  @doc """
  Return the real part of a complex number
  """
  @spec real(a :: complex) :: number
  def real(a = {a_r, _}) do
    a_r
  end

  @doc """
  Return the imaginary part of a complex number
  """
  @spec imaginary(a :: complex) :: number
  def imaginary(a = {_, a_i}) do
    a_i
  end

  @doc """
  Multiply two complex numbers, or a real and a complex number
  """
  @spec mul(a :: complex | number, b :: complex | number) :: complex
  def mul(a = {a_r, a_i}, b = {b_r, b_i}) do
    {a_r * b_r - a_i * b_i, a_i * b_r + a_r * b_i}
  end

  def mul(a = {a_r, a_i}, b) do
    {a_r * b, a_i * b}
  end

  def mul(a, b = {b_r, b_i}) do
    {a * b_r, a * b_i}
  end

  @doc """
  Add two complex numbers, or a real and a complex number
  """
  @spec add(a :: complex | number, b :: complex | number) :: complex
  def add(a = {a_r, a_i}, b = {b_r, b_i}) do
    {a_r + b_r, a_i + b_i}
  end

  def add(a = {a_r, a_i}, b) do
    {a_r + b, a_i}
  end

  def add(a, b = {b_r, b_i}) do
    {a + b_r, b_i}
  end

  @doc """
  Subtract two complex numbers, or a real and a complex number
  """
  @spec sub(a :: complex | number, b :: complex | number) :: complex
  def sub(a = {a_r, a_i}, b = {b_r, b_i}) do
    {a_r - b_r, a_i - b_i}
  end

  def sub(a, b = {b_r, b_i}) do
    {a - b_r, -b_i}
  end

  def sub(a = {a_r, a_i}, b) do
    {a_r - b, a_i}
  end

  @doc """
  Divide two complex numbers, or a real and a complex number
  """
  @spec div(a :: complex | number, b :: complex | number) :: complex
  def div(a = {a_r, a_i}, b = {b_r, b_i}) do
    denum = b_r * b_r + b_i * b_i
    {(a_r * b_r + a_i * b_i) / denum, (a_i * b_r - a_r * b_i) / denum}
  end

  def div(a = {a_r, a_i}, b) do
    denum = b * b
    {a_r * b / denum, a_i * b / denum}
  end

  def div(a, b = {b_r, b_i}) do
    denum = b_r * b_r + b_i * b_i
    {a * b_r / denum, -a * b_i / denum}
  end

  @doc """
  Absolute value of a complex number
  """
  @spec abs(a :: complex) :: number
  def abs(a = {a_r, a_i}) do
    :math.sqrt(a_r * a_r + a_i * a_i)
  end

  @doc """
  Conjugate of a complex number
  """
  @spec conjugate(a :: complex) :: complex
  def conjugate(a = {a_r, a_i}) do
    {a_r, -a_i}
  end

  @doc """
  Exponential of a complex number
  """
  @spec exp(a :: complex) :: complex
  def exp(a = {a_r, a_i}) do
    exp_r = :math.exp(a_r)
    {exp_r * :math.cos(a_i), exp_r * :math.sin(a_i)}
  end
end
