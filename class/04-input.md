---
layout: default
title: 04. 입력받고 출력하기
parent: 1부. 제어문과 자료형
nav_order: 4
---

# 04. 입력받고 출력하기

{: .highlight }
**오늘의 목표**: `input()`으로 값을 입력받아 계산하고, f-string으로 결과를 출력한다.

---

## 필요한 이유

지금까지는 값을 바꾸려면 코드를 고쳐야 했다. 프로그램이 실행될 때 값을 입력받으면, 코드를 고치지 않고 여러 값을 계산할 수 있다.

---

## 🛠️ 기본 문법

```text
변수 = input("안내 문구")
```

| 부분 | 뜻 |
|:-------|:-------|
| `input( )` | 키보드로 입력할 때까지 기다림. Enter를 누르면 끝남 |
| `"안내 문구"` | 무엇을 입력할지 알려주는 글자 |
| `변수 =` | 입력받은 값을 변수에 저장 |

```python
name = input("이름: ")
print("입력한 이름:", name)
```
> {: .result .fs-3 }
> > 이름: 김신소  
> > 입력한 이름: 김신소

---

## 입력받은 값은 글자

두 수를 입력받아 더하는 코드이다. 10과 20을 입력하면 30이 나오지 않는다.

```python
a = input("첫 번째 수: ")
b = input("두 번째 수: ")
print("합:", a + b)
```
> {: .result .fs-3 }
> > 첫 번째 수: 10  
> > 두 번째 수: 20  
> > 합: 1020

`input()`으로 받은 값은 항상 **글자**이다. 글자끼리 더하면 이어 붙는다. `type()`으로 확인하면 `str`이 나온다.

```python
a = input("첫 번째 수: ")
print(type(a))
```
> {: .result .fs-3 }
> > 첫 번째 수: 10  
> > &lt;class \'str\'&gt;

계산하려면 숫자로 바꿔야 한다.

```python
a = int(input("첫 번째 수: "))
b = int(input("두 번째 수: "))
print("합:", a + b)
```
> {: .result .fs-3 }
> > 첫 번째 수: 10  
> > 두 번째 수: 20  
> > 합: 30

`int(input("첫 번째 수: "))`는 안쪽부터 실행된다. 먼저 입력받고, 받은 글자를 정수로 바꾼다.

| 입력할 값 | 쓰는 코드 |
|:-------|:-------|
| 이름, 기호 같은 글자 | `input("이름: ")` |
| 개수, 번호 같은 정수 | `int(input("개수: "))` |
| 온도, 길이 같은 실수 | `float(input("온도: "))` |

---

## f-string: 글자 안에 값 넣기

따옴표 앞에 `f`를 붙이고, 값을 넣을 자리에 `{변수}`를 쓴다.

```python
metal = "철"
point = 1538
print(f"{metal}의 녹는점은 {point}도")
```
> {: .result .fs-3 }
> > 철의 녹는점은 1538도

쉼표로 출력할 때와 달리 빈칸이 저절로 들어가지 않으므로, 원하는 모양 그대로 출력할 수 있다.

### **소수점 자리 정하기**

```python
average = 10 / 3
print(f"평균: {average}")
print(f"평균: {average:.2f}")
```
> {: .result .fs-3 }
> > 평균: 3.3333333333333335  
> > 평균: 3.33

| 코드 | 뜻 |
|:-------|:-------|
| `{average:.1f}` | 소수점 첫째 자리까지 |
| `{average:.2f}` | 소수점 둘째 자리까지 |

---

## 🤔 출력 예측

실행하기 전에 출력값을 예측해 보시오.

```python
x = 25
print("온도: {x}도")
print(f"온도: {x}도")
print(f"다음 온도: {x + 1}도")
```

<details markdown="1">
<summary>결과 보기</summary>

> {: .result .fs-3 }
> > 온도: {x}도  
> > 온도: 25도  
> > 다음 온도: 26도

- `f`가 없으면 `{x}`가 그대로 출력된다.
- `{ }` 안에는 계산식도 쓸 수 있다.

</details>

---

## ⚠️ 자주 만나는 오류

| 오류 메시지 | 원인 | 고치는 법 |
|:-------|:-------|:-------|
| `TypeError: can only concatenate str (not "int") to str` | 입력받은 글자에 숫자를 더함 | `int()`나 `float()`로 바꾸기 |
| `ValueError: invalid literal for int() with base 10: '3.7'` | `int()`로 받는데 소수를 입력함 | `float()` 쓰기 |
| `ValueError: could not convert string to float: '25도'` | 숫자가 아닌 글자를 함께 입력함 | 숫자만 입력하기 |
| `SyntaxError: '(' was never closed` | `int(input("수: ")`처럼 괄호가 하나 모자람 | 끝에 `)` 두 개 쓰기 |

---

## ✍️ 실습

Thonny에서 새 파일을 만들고 직접 입력하시오.

### **실습 1. 따라 하기: 섭씨를 켈빈으로**

1. 아래 코드를 입력하고 실행하시오.
2. 25, 0, 660을 각각 입력해 결과를 확인하시오.

```python
celsius = float(input("섭씨온도: "))
kelvin = celsius + 273.15
print(f"절대온도: {kelvin:.2f} K")
```
> {: .result .fs-3 }
> > 섭씨온도: 25  
> > 절대온도: 298.15 K

### **실습 2. 조금 바꾸기: 섭씨를 화씨로**

실습 1의 코드를 고쳐, 섭씨온도를 입력받아 **화씨온도**를 소수점 첫째 자리까지 출력하시오.

- 화씨온도 = 섭씨온도 × 1.8 + 32

> {: .result .fs-3 }
> > 섭씨온도: 25  
> > 화씨온도: 77.0 F

<details markdown="1">
<summary>힌트</summary>

- 계산식과 출력하는 줄, 두 곳을 고친다.
- 변수 이름을 `kelvin`에서 `fahrenheit`로 바꾸면 두 줄 모두 바꿔야 한다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
celsius = float(input("섭씨온도: "))
fahrenheit = celsius * 1.8 + 32
print(f"화씨온도: {fahrenheit:.1f} F")
```

</details>

### **실습 3. 혼자 쓰기: 더치페이**

총금액과 인원수를 입력받아, 한 사람이 낼 금액과 남는 금액을 출력하시오. 한 사람이 낼 금액은 1원 단위까지 구하고, 나누어떨어지지 않는 금액은 남긴다.

> {: .result .fs-3 }
> > 총금액: 35000  
> > 인원수: 3  
> > 한 사람당 11666원  
> > 남는 금액 2원

<details markdown="1">
<summary>힌트 1</summary>

- 총금액과 인원수는 모두 정수이다.

</details>

<details markdown="1">
<summary>힌트 2</summary>

- 한 사람이 낼 금액은 나눈 몫, 남는 금액은 나머지이다.
- 몫은 `//`, 나머지는 `%`로 구한다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
price = int(input("총금액: "))
people = int(input("인원수: "))
each = price // people
rest = price % people
print(f"한 사람당 {each}원")
print(f"남는 금액 {rest}원")
```

</details>

---

## 📝 퀴즈

e캠퍼스 **시험 및 설문**에서 오늘 퀴즈를 제출하시오.

---

## 더 해보기

- **도전**: 더치페이 코드를 고쳐, 한 사람이 낼 금액을 100원 단위로 내리시오. 총금액이 35000원이고 3명이면 11600원이다.
- **교재**: [점프 투 파이썬 02-2 문자열 자료형](https://wikidocs.net/13) (f-string 부분)
