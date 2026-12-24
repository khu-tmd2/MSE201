---
layout: default
title: 06. if ② 여러 갈래로 나누기
parent: 1부. 제어문과 자료형
nav_order: 6
---

# 06. if ② 여러 갈래로 나누기

{: .highlight }
**오늘의 목표**: `elif`로 세 갈래 이상을 나누고, `and`와 `or`로 조건을 묶는다.

---

## 필요한 이유

`if`와 `else`는 두 갈래만 나눌 수 있다. 점수를 A, B, C로 나누거나 용액을 산성, 중성, 염기성으로 나누려면 갈래가 더 필요하다. 갈래를 추가하는 문법이 `elif`이다.

---

## 🛠️ 기본 문법

```text
if 조건1:
    조건1이 참일 때 실행할 코드
elif 조건2:
    조건1은 거짓이고 조건2가 참일 때 실행할 코드
else:
    모두 거짓일 때 실행할 코드
```

| 부분 | 뜻 |
|:-------|:-------|
| `if` | 첫 번째 조건. 맨 앞에 한 번 |
| `elif` | 다음 조건. 여러 번 사용 가능 |
| `else` | 앞의 조건이 모두 거짓일 때. 맨 뒤에 한 번, 생략 가능 |

- 조건은 위에서부터 차례로 확인한다.
- 처음으로 참이 된 곳 **하나만** 실행하고, 나머지는 확인하지 않는다.

---

## 첫 번째 elif 문

```python
score = 85

if score >= 90:
    print("A")
elif score >= 80:
    print("B")
else:
    print("C")
```
> {: .result .fs-3 }
> > B

`score`의 값에 따라 확인하는 조건이 달라진다.

| `score`의 값 | `score >= 90` | `score >= 80` | 출력 |
|:-------|:-------|:-------|:-------|
| `95` | `True` | 확인하지 않음 | A |
| `85` | `False` | `True` | B |
| `70` | `False` | `False` | C |

---

## 조건 묶기: and, or

| 기호 | 뜻 | 참이 되는 경우 |
|:-------|:-------|:-------|
| `조건1 and 조건2` | 그리고 | 둘 다 참일 때 |
| `조건1 or 조건2` | 또는 | 하나라도 참일 때 |

### **and: 범위 확인**

```python
temperature = 23

if temperature >= 20 and temperature <= 25:
    print("적정 온도")
else:
    print("온도 조절 필요")
```
> {: .result .fs-3 }
> > 적정 온도

### **or: 하나라도 해당하는지 확인**

```python
temperature = 80
pressure = 5

if temperature > 100 or pressure > 3:
    print("장비 정지")
else:
    print("정상")
```
> {: .result .fs-3 }
> > 장비 정지

`temperature > 100`은 거짓이지만 `pressure > 3`이 참이므로 전체가 참이다.

{: .warning }
> **`and`와 `or`의 양쪽에는 완전한 비교식을 쓴다.**
> - 잘못된 예: `temperature >= 20 and <= 25`
> - 올바른 예: `temperature >= 20 and temperature <= 25`

---

## 🤔 출력 예측

실행하기 전에 출력값을 예측해 보시오.

```python
score = 95

if score >= 60:
    print("C")
elif score >= 80:
    print("B")
elif score >= 90:
    print("A")
```

<details markdown="1">
<summary>결과 보기</summary>

> {: .result .fs-3 }
> > C

- 첫 조건 `95 >= 60`이 참이므로 C를 출력하고 끝난다.
- 아래의 `score >= 90`은 확인하지 않는다.
- `>=`로 나눌 때는 **큰 기준부터** 써야 한다.

</details>

---

## ⚠️ 자주 만나는 오류

| 오류 메시지 | 원인 | 고치는 법 |
|:-------|:-------|:-------|
| `SyntaxError: expected ':'` | `elif` 대신 `else if`를 씀. 또는 콜론이 없음 | `elif 조건:`으로 쓰기 |
| `SyntaxError: invalid syntax` | `elif`나 `and` 뒤에 비교식이 빠짐 | 완전한 비교식 쓰기 |

오류 메시지 없이 결과만 틀리는 경우도 있다.

| 잘못 쓴 코드 | 문제 | 고치는 법 |
|:-------|:-------|:-------|
| `if number == 1 or 2:` | 항상 참이 됨 | `if number == 1 or number == 2:` |
| `elif` 자리에 `if`를 씀 | 앞의 결과와 관계없이 또 확인함 | `elif`로 바꾸기 |

---

## ✍️ 실습

Thonny에서 새 파일을 만들고 직접 입력하시오.

### **실습 1. 따라 하기: 용액의 성질**

1. 아래 코드를 입력하고 실행하시오.
2. `ph`를 7, 10으로 바꿔 각각 실행하시오.

```python
ph = 3.5

if ph < 7:
    print("산성")
elif ph == 7:
    print("중성")
else:
    print("염기성")
```
> {: .result .fs-3 }
> > 산성

### **실습 2. 조금 바꾸기: 물의 상태**

아래 코드는 물의 상태를 고체와 액체로만 나눈다. **`elif`를 추가해** 기체까지 세 가지로 나누시오. 압력은 1기압으로 한다.

- 0도 미만: 고체
- 0도 이상 100도 미만: 액체
- 100도 이상: 기체

```python
temperature = 120

if temperature < 0:
    print("고체")
else:
    print("액체")
```

`temperature`를 바꿔 아래와 같이 나오는지 확인하시오.

| `temperature` | 출력 |
|:-------|:-------|
| `120` | 기체 |
| `100` | 기체 |
| `25` | 액체 |
| `-10` | 고체 |

<details markdown="1">
<summary>힌트</summary>

- `if`와 `else` 사이에 `elif`를 넣는다.
- `elif`까지 왔다면 이미 0도 이상이다. 100도 미만인지만 확인하면 된다.
- `else`에서 출력하는 내용도 바꿔야 한다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
temperature = 120

if temperature < 0:
    print("고체")
elif temperature < 100:
    print("액체")
else:
    print("기체")
```

</details>

### **실습 3. 혼자 쓰기: 시료 보관 조건**

온도와 습도를 입력받아 시료를 보관할 수 있는지 출력하시오.

- 온도 25도 이하, 습도 50% 이하를 **모두** 만족하면 "보관 가능"
- 하나라도 만족하지 않으면 "보관 불가"

> {: .result .fs-3 }
> > 온도: 22.5  
> > 습도: 40  
> > 보관 가능

> {: .result .fs-3 }
> > 온도: 22.5  
> > 습도: 65  
> > 보관 불가

<details markdown="1">
<summary>힌트 1</summary>

- 소수를 입력받을 수 있으므로 `float()`로 바꾼다.

</details>

<details markdown="1">
<summary>힌트 2</summary>

- 두 조건을 모두 만족해야 하므로 `and`로 묶는다.
- 갈래는 두 개이므로 `if`와 `else`만 있으면 된다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
temperature = float(input("온도: "))
humidity = float(input("습도: "))

if temperature <= 25 and humidity <= 50:
    print("보관 가능")
else:
    print("보관 불가")
```

</details>

---

## 📝 퀴즈

e캠퍼스 **시험 및 설문**에서 오늘 퀴즈를 제출하시오.

---

## 더 해보기

- **도전**: 점의 좌표 `x`, `y`를 입력받아 중심이 원점이고 반지름이 5인 원의 내부, 경계, 외부 중 어디에 있는지 출력하시오. `x * x + y * y`를 25와 비교하면 된다.
- **교재**: [점프 투 파이썬 03-1 if문](https://wikidocs.net/20)
