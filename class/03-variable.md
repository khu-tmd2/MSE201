---
layout: default
title: 03. 변수와 숫자
parent: 1부. 제어문과 자료형
nav_order: 3
---

# 03. 변수와 숫자

{: .highlight }
**오늘의 목표**: 값을 변수에 저장하고, 정수와 실수를 계산한다.

---

## 필요한 이유

가로 12, 세로 5인 시편의 넓이와 둘레를 구하는 코드이다.

```python
print(12 * 5)
print(2 * (12 + 5))
```
> {: .result .fs-3 }
> > 60  
> > 34

가로 길이가 바뀌면 `12`를 모두 찾아 고쳐야 한다. 값에 이름을 붙여 저장해 두면 한 곳만 고치면 된다. 이렇게 값을 저장하는 이름이 **변수**이다.

---

## 🛠️ 기본 문법

```text
변수이름 = 값
```

`=`는 "같다"가 아니라 **오른쪽 값을 왼쪽 변수에 저장한다**는 뜻이다.

```python
width = 12
height = 5
area = width * height
print("넓이:", area)
```
> {: .result .fs-3 }
> > 넓이: 60

| 변수 이름 규칙 | 되는 예 | 안 되는 예 |
|:-------|:-------|:-------|
| 숫자로 시작할 수 없음 | `sample1` | `1sample` |
| 빈칸을 쓸 수 없음 | `melting_point` | `melting point` |
| 파이썬이 쓰는 단어는 쓸 수 없음 | `number` | `if`, `for` |

대문자와 소문자는 서로 다른 이름으로 본다. `Area`와 `area`는 다른 변수이다.

---

## 정수와 실수

| 종류 | 파이썬 이름 | 예 |
|:-------|:-------|:-------|
| 정수 | `int` | `26`, `0`, `-10` |
| 실수 | `float` | `3.14`, `5.0`, `-273.15` |

`5`는 정수이고 `5.0`은 실수이다.

### **계산 기호**

| 기호 | 뜻 | 예 | 결과 |
|:-------|:-------|:-------|:-------|
| `+` `-` `*` | 더하기, 빼기, 곱하기 | `7 * 2` | `14` |
| `/` | 나누기. 결과는 항상 실수 | `7 / 2` | `3.5` |
| `//` | 나눈 몫 | `7 // 2` | `3` |
| `%` | 나눈 나머지 | `7 % 2` | `1` |
| `**` | 거듭제곱 | `7 ** 2` | `49` |

### **몫과 나머지 사용하기**

200초를 분과 초로 바꾸는 코드이다. 60으로 나눈 몫이 분, 나머지가 초이다.

```python
total = 200
minutes = total // 60
seconds = total % 60
print(minutes, "분", seconds, "초")
```
> {: .result .fs-3 }
> > 3 분 20 초

### **정수와 실수 바꾸기**

| 코드 | 하는 일 | 결과 |
|:-------|:-------|:-------|
| `int(3.7)` | 정수로 바꾸기. 소수점 아래는 **버림** | `3` |
| `float(5)` | 실수로 바꾸기 | `5.0` |
| `int("25")` | 글자를 정수로 바꾸기 | `25` |
| `float("3.7")` | 글자를 실수로 바꾸기 | `3.7` |

`"25"`는 따옴표가 있으므로 숫자가 아니라 글자이다. 글자를 숫자로 바꾸는 방법은 다음 시간에 계속 쓴다.

---

## 🤔 출력 예측

실행하기 전에 출력값을 예측해 보시오.

```python
x = 1
y = x + 1
x = 10
print(x)
print(y)
```

<details markdown="1">
<summary>결과 보기</summary>

> {: .result .fs-3 }
> > 10  
> > 2

- `y = x + 1`을 실행할 때 `x`는 1이므로 `y`에는 2가 저장된다.
- 나중에 `x`를 바꿔도 이미 저장된 `y`는 바뀌지 않는다.

</details>

---

## ⚠️ 자주 만나는 오류

| 오류 메시지 | 원인 | 고치는 법 |
|:-------|:-------|:-------|
| `NameError: name 'area' is not defined` | 값을 저장하기 전에 사용함. 또는 이름을 다르게 씀 | 이름과 순서 확인하기 |
| `SyntaxError: cannot assign to literal here...` | `12 = width`처럼 순서를 바꿔 씀 | `width = 12`로 쓰기 |
| `SyntaxError: invalid decimal literal` | 변수 이름이 숫자로 시작함 | `sample1`처럼 바꾸기 |
| `ValueError: invalid literal for int() with base 10: '3.7'` | 소수점이 있는 글자를 `int()`로 바꿈 | `float()` 쓰기 |

---

## ✍️ 실습

Thonny에서 새 파일을 만들고 직접 입력하시오.

### **실습 1. 따라 하기: 시편의 넓이**

1. 아래 코드를 입력하고 실행하시오.
2. `width`를 20으로 바꿔 실행하시오.
3. 둘레를 구해 출력하는 코드를 추가하시오.

```python
width = 12.5
height = 4
area = width * height
print("넓이:", area)
```
> {: .result .fs-3 }
> > 넓이: 50.0

### **실습 2. 조금 바꾸기: 밀도 구하기**

아래 코드는 직육면체 시편의 부피를 구한다. **코드를 추가해** 밀도까지 출력하시오.

- 시편의 질량: 81 g
- 밀도 = 질량 / 부피

```python
a = 2
b = 3
c = 5
volume = a * b * c
print("부피:", volume)
```

고친 뒤의 출력은 다음과 같다.

> {: .result .fs-3 }
> > 부피: 30  
> > 밀도: 2.7

<details markdown="1">
<summary>힌트</summary>

- 질량을 저장하는 변수 `mass`를 만든다.
- 밀도를 계산해 `density`에 저장한 뒤 출력한다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
a = 2
b = 3
c = 5
volume = a * b * c
print("부피:", volume)

mass = 81
density = mass / volume
print("밀도:", density)
```

밀도가 2.7 g/cm³인 금속은 알루미늄이다.

</details>

### **실습 3. 혼자 쓰기: 초를 시, 분, 초로**

열처리 시간 5000초를 시, 분, 초로 바꿔 출력하시오.

> {: .result .fs-3 }
> > 1 시간 23 분 20 초

<details markdown="1">
<summary>힌트 1</summary>

- 1시간은 3600초이다. 3600으로 나눈 몫이 시간이다.
- 3600으로 나눈 나머지는 시간을 빼고 남은 초이다.

</details>

<details markdown="1">
<summary>힌트 2</summary>

- 남은 초를 `rest`에 저장한다.
- `rest`를 위의 200초 예제와 같은 방법으로 분과 초로 나눈다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
total = 5000
hours = total // 3600
rest = total % 3600
minutes = rest // 60
seconds = rest % 60
print(hours, "시간", minutes, "분", seconds, "초")
```

</details>

---

## 📝 퀴즈

e캠퍼스 **시험 및 설문**에서 오늘 퀴즈를 제출하시오.

---

## 더 해보기

- **도전**: 세 자리 정수 `374`를 변수에 저장하고, `//`와 `%`만 사용해 백의 자리, 십의 자리, 일의 자리를 따로 출력하시오.
- **교재**: [점프 투 파이썬 02-1 숫자형](https://wikidocs.net/12)
