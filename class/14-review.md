---
layout: default
title: 14. 데이터 처리와 1부 정리
parent: 1부. 제어문과 자료형
nav_order: 14
---

# 14. 데이터 처리와 1부 정리

{: .highlight }
**오늘의 목표**: 지금까지 배운 문법을 모아, 데이터에서 필요한 값만 골라 계산한다. 새 문법은 없다.

---

## 필요한 이유

센서나 장비의 데이터는 `"25.1 24.8 -999 25.3"`처럼 한 줄의 문자열로 들어오는 경우가 많다. `-999`는 측정에 실패했다는 표시이다. 평균을 구하려면 문자열을 나누고, 숫자로 바꾸고, 잘못된 값을 걸러내야 한다.

---

## 🛠️ 기본 문법

| 순서 | 할 일 | 코드 | 배운 회차 |
|:-------|:-------|:-------|:-------|
| 1 | 문자열을 나눠 리스트로 | `parts = line.split()` | 10 |
| 2 | 하나씩 꺼내기 | `for x in parts:` | 11 |
| 3 | 숫자로 바꾸기 | `value = float(x)` | 3 |
| 4 | 필요한 값만 고르기 | `if value > 0:` | 9 |
| 5 | 더하기, 세기, 모으기 | 아래 표 | 8, 9, 11 |

| 구하는 것 | `for` 앞 | `if` 안 |
|:-------|:-------|:-------|
| 합계 | `total = 0` | `total += value` |
| 개수 | `count = 0` | `count += 1` |
| 리스트 | `good = []` | `good.append(value)` |

---

## 첫 번째 예제: 잘못된 값을 빼고 평균 구하기

```python
line = "25.1 24.8 -999 25.3"
parts = line.split()
print(parts)

total = 0
count = 0
for x in parts:
    value = float(x)
    if value > 0:
        total += value
        count += 1

print(f"개수: {count}")
print(f"평균: {total / count:.2f}")
```
> {: .result .fs-3 }
> > [\'25.1\', \'24.8\', \'-999\', \'25.3\']  
> > 개수: 3  
> > 평균: 25.07

| 반복 | `x` (문자열) | `value` (실수) | `value > 0` | `total` | `count` |
|:-------|:-------|:-------|:-------|:-------|:-------|
| 1번째 | `"25.1"` | `25.1` | `True` | `25.1` | `1` |
| 2번째 | `"24.8"` | `24.8` | `True` | `49.9` | `2` |
| 3번째 | `"-999"` | `-999.0` | `False` | `49.9` | `2` |
| 4번째 | `"25.3"` | `25.3` | `True` | `75.2` | `3` |

{: .important }
> **`split()`으로 나눈 값은 모두 문자열이다.**
> - 계산하거나 비교하기 전에 `int()`나 `float()`로 바꾼다.
> - 헷갈리면 `print(type(x))`로 확인한다.

---

## 1부 한눈에 보기

| 하고 싶은 일 | 코드 | 회차 |
|:-------|:-------|:-------|
| 출력하기 | `print(f"평균: {x:.2f}")` | [2](02-print.html), [4](04-input.html) |
| 자료형 확인하기 | `type(x)` | [3](03-variable.html) |
| 숫자로 바꾸기 | `int(x)`, `float(x)` | [3](03-variable.html) |
| 몫과 나머지 | `a // b`, `a % b` | [3](03-variable.html) |
| 입력받기 | `x = int(input("수: "))` | [4](04-input.html) |
| 조건 나누기 | `if`, `elif`, `else` | [5](05-if.html), [6](06-elif.html) |
| 조건 묶기 | `and`, `or` | [6](06-elif.html) |
| 정해진 횟수만큼 반복 | `for i in range(1, 11):` | [7](07-for1.html) |
| 합계와 개수 | `total += x`, `count += 1` | [8](08-for2.html), [9](09-for-if.html) |
| 문자열 잘라내기 | `s[0:2]` | [10](10-string.html) |
| 리스트에 추가하기 | `data.append(x)` | [11](11-list.html) |
| 이름으로 값 찾기 | `melting["Fe"]` | [12](12-dict.html) |
| 조건이 참인 동안 반복 | `while`, `break` | [13](13-while.html) |

### **자료형 정리**

| 자료형 | 예 | 값 꺼내기 | 값 바꾸기 |
|:-------|:-------|:-------|:-------|
| `int` | `5` | | |
| `float` | `5.0` | | |
| `str` | `"Fe"` | `s[0]` | 불가능 |
| `list` | `[660, 1538]` | `data[0]` | `data[0] = 700` |
| `dict` | `{"Al": 660}` | `d["Al"]` | `d["Al"] = 700` |

---

## 🤔 출력 예측

실행하기 전에 출력값을 예측해 보시오.

```python
data = "3 5 2".split()
print(data[0] + data[1])
print(int(data[0]) + int(data[1]))
print(len(data))
```

<details markdown="1">
<summary>결과 보기</summary>

> {: .result .fs-3 }
> > 35  
> > 8  
> > 3

- `data[0]`과 `data[1]`은 문자열이므로 더하면 이어 붙는다.
- `int()`로 바꾼 뒤에 더해야 8이 된다.

</details>

---

## ⚠️ 자주 만나는 오류

| 오류 메시지 | 원인 | 고치는 법 |
|:-------|:-------|:-------|
| `TypeError: unsupported operand type(s) for +=: 'int' and 'str'` | 문자열을 숫자에 더함 | `float()`로 바꾸기 |
| `ValueError: could not convert string to float: '25.1,24.8'` | 쉼표로 나뉜 데이터를 `split()`으로 나눔 | `split(",")` 쓰기 |
| `AttributeError: 'list' object has no attribute 'split'` | 이미 나눈 리스트를 또 나눔 | `type()`으로 자료형 확인하기 |
| `ZeroDivisionError: division by zero` | 조건에 맞는 값이 없어 `count`가 0 | 조건 확인하기 |

---

## ✍️ 실습

Thonny에서 새 파일을 만들고 직접 입력하시오.

### **실습 1. 따라 하기: 센서 데이터의 평균**

1. 아래 코드를 입력하고 실행하시오.
2. `line`의 끝에 값을 두 개 추가하고 다시 실행하시오.

```python
line = "25.1 24.8 25.3 24.9 25.4"
parts = line.split()

total = 0
for x in parts:
    total += float(x)
average = total / len(parts)
print(f"평균: {average:.2f}")
```
> {: .result .fs-3 }
> > 평균: 25.10

### **실습 2. 조금 바꾸기: 양수만 모으기**

아래 코드는 모든 값을 숫자로 바꿔 리스트에 모은다. 코드를 고쳐 **양수만** 모으시오.

```python
line = "10.2 -5.5 15.3 20.0 -1.2 7.8"

good = []
for x in line.split():
    value = float(x)
    good.append(value)
print(good)
```

고친 뒤의 출력은 다음과 같다.

> {: .result .fs-3 }
> > [10.2, 15.3, 20.0, 7.8]

<details markdown="1">
<summary>힌트</summary>

- `append()`를 하기 전에 `value`가 0보다 큰지 확인한다.
- `append()` 줄은 `if` 안으로 더 들여쓴다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
line = "10.2 -5.5 15.3 20.0 -1.2 7.8"

good = []
for x in line.split():
    value = float(x)
    if value > 0:
        good.append(value)
print(good)
```

</details>

### **실습 3. 혼자 쓰기: 두께 검사**

시편의 두께를 한 줄로 입력받는다. **9.5 이상 10.5 이하**이면 합격이다. 합격한 값의 리스트, 개수, 평균을 출력하시오. 합격한 값은 하나 이상 있다고 가정한다.

> {: .result .fs-3 }
> > 두께: 10.1 9.8 10.7 9.4 10.3  
> > 합격: [10.1, 9.8, 10.3]  
> > 개수: 3개  
> > 평균: 10.07

<details markdown="1">
<summary>힌트 1</summary>

- 입력받은 값은 한 줄의 문자열이다. 숫자로 바로 바꾸지 말고 먼저 `split()`으로 나눈다.
- 실습 2의 코드에서 시작하면 된다.

</details>

<details markdown="1">
<summary>힌트 2</summary>

- 조건은 `value >= 9.5 and value <= 10.5`이다.
- 개수는 `len(good)`으로 구할 수 있다.
- 합계는 `append()`와 같은 자리에서 함께 구한다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
line = input("두께: ")

good = []
total = 0
for x in line.split():
    value = float(x)
    if value >= 9.5 and value <= 10.5:
        good.append(value)
        total += value

print(f"합격: {good}")
print(f"개수: {len(good)}개")
print(f"평균: {total / len(good):.2f}")
```

</details>

---

## 📝 퀴즈

e캠퍼스 **시험 및 설문**에서 오늘 퀴즈를 제출하시오.

---

## 더 해보기

- **도전**: 금속 기호를 `"Al Ag Cu"`처럼 한 줄로 입력받아, 12회의 녹는점 표에서 하나씩 찾아 출력하시오. 표에 없는 금속은 "자료 없음"을 출력한다.
