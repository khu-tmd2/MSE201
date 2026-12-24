---
layout: default
title: 09. for ③ 조건에 맞는 것만 고르기
parent: 1부. 제어문과 자료형
nav_order: 9
---

# 09. for ③ 조건에 맞는 것만 고르기

{: .highlight }
**오늘의 목표**: `for` 안에 `if`를 넣어 조건에 맞는 숫자만 출력하고 개수를 센다.

---

## 필요한 이유

`for`는 꺼낸 숫자를 모두 똑같이 처리한다. 짝수만 출력하거나 기준을 넘은 측정값만 세려면, 숫자를 꺼낼 때마다 조건을 확인해야 한다. 그래서 `for` 안에 `if`를 넣는다.

---

## 🛠️ 기본 문법

```text
for 변수 in range(시작, 끝):
    if 조건:
        조건이 참일 때 실행할 코드
```

| 부분 | 들여쓰기 | 실행 |
|:-------|:-------|:-------|
| `for` 줄 | 없음 | 반복 시작 |
| `if` 줄 | 4칸 | 반복할 때마다 조건 확인 |
| `if`에 속한 줄 | 8칸 | 조건이 참일 때만 |

콜론(`:`) 뒤에서 Enter를 누르면 Thonny가 자동으로 4칸 더 들여쓴다.

---

## 첫 번째 예제: 짝수만 출력

```python
for i in range(1, 5):
    if i % 2 == 0:
        print(i)
```
> {: .result .fs-3 }
> > 2  
> > 4

숫자는 네 번 꺼내지만 출력은 두 번만 한다.

| 반복 | `i`의 값 | `i % 2` | `i % 2 == 0` | 출력 |
|:-------|:-------|:-------|:-------|:-------|
| 1번째 | `1` | `1` | `False` | 없음 |
| 2번째 | `2` | `0` | `True` | 2 |
| 3번째 | `3` | `1` | `False` | 없음 |
| 4번째 | `4` | `0` | `True` | 4 |

---

## 개수 세기

합계를 구할 때와 모양이 같다. 꺼낸 숫자를 더하는 대신 **1을 더한다**.

```python
count = 0
for i in range(1, 11):
    if i % 3 == 0:
        count += 1
print(f"3의 배수: {count}개")
```
> {: .result .fs-3 }
> > 3의 배수: 3개

1부터 10까지의 3의 배수는 3, 6, 9이다. `count += 1`은 조건이 참인 세 번만 실행된다.

| 구하는 것 | 시작 | 반복 안에서 |
|:-------|:-------|:-------|
| 합계 | `total = 0` | `total += i` |
| 개수 | `count = 0` | `count += 1` |

---

## 🤔 출력 예측

실행하기 전에 출력값을 예측해 보시오. 들여쓰기 깊이에 주의한다.

```python
for i in range(1, 4):
    if i == 2:
        print("재측정")
    print(f"시료 {i}")
```

<details markdown="1">
<summary>결과 보기</summary>

> {: .result .fs-3 }
> > 시료 1  
> > 재측정  
> > 시료 2  
> > 시료 3

- `print("재측정")`은 8칸이므로 `if`에 속한다. `i`가 2일 때만 실행된다.
- `print(f"시료 {i}")`는 4칸이므로 `for`에 속한다. 반복할 때마다 실행된다.

</details>

---

## ⚠️ 자주 만나는 오류

| 오류 메시지 | 원인 | 고치는 법 |
|:-------|:-------|:-------|
| `IndentationError: expected an indented block after 'if'...` | `if`에 속한 줄을 더 들여쓰지 않음 | 8칸으로 맞추기 |
| `IndentationError: unindent does not match any outer indentation level` | 들여쓰기 칸 수가 맞지 않음 (예: 6칸) | 4칸 또는 8칸으로 맞추기 |

오류 메시지 없이 결과만 틀리는 경우도 있다.

| 잘못 쓴 코드 | 문제 | 고치는 법 |
|:-------|:-------|:-------|
| `count = 0`을 `for` 안에 씀 | 반복할 때마다 0으로 돌아감 | `for` 앞으로 옮기기 |
| `count += 1`을 4칸만 들여씀 | 조건과 관계없이 모두 셈 | 8칸으로 맞추기 |
| `print(count)`를 들여씀 | 반복할 때마다 출력됨 | 들여쓰지 않기 |

---

## ✍️ 실습

Thonny에서 새 파일을 만들고 직접 입력하시오.

### **실습 1. 따라 하기: 짝수만 출력**

1. 아래 코드를 입력하고 실행하시오.
2. 조건을 고쳐 홀수만 출력하시오.

```python
for i in range(1, 11):
    if i % 2 == 0:
        print(f"{i}은(는) 짝수")
```
> {: .result .fs-3 }
> > 2은(는) 짝수  
> > 4은(는) 짝수  
> > 6은(는) 짝수  
> > 8은(는) 짝수  
> > 10은(는) 짝수

### **실습 2. 조금 바꾸기: 3의 배수의 개수**

아래 코드는 1부터 30까지의 3의 배수를 모두 출력한다. 코드를 고쳐 **개수만** 출력하시오.

```python
for i in range(1, 31):
    if i % 3 == 0:
        print(i)
```

고친 뒤의 출력은 다음과 같다.

> {: .result .fs-3 }
> > 3의 배수: 10개

<details markdown="1">
<summary>힌트</summary>

- `for` 앞에서 `count`를 0으로 시작한다.
- `print(i)`를 `count`에 1을 더하는 코드로 바꾼다.
- 반복이 끝난 뒤 `count`를 출력한다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
count = 0
for i in range(1, 31):
    if i % 3 == 0:
        count += 1
print(f"3의 배수: {count}개")
```

</details>

### **실습 3. 혼자 쓰기: 합격한 시료의 개수**

시료 5개의 경도를 하나씩 입력받아, 60 이상인 시료의 개수를 출력하시오.

> {: .result .fs-3 }
> > 경도: 55  
> > 경도: 62  
> > 경도: 60  
> > 경도: 48  
> > 경도: 71  
> > 합격: 3개

<details markdown="1">
<summary>힌트 1</summary>

- 8회 실습 3처럼 `input()`을 `for` 안에 쓴다. 이번에는 다섯 번 반복한다.
- 먼저 다섯 번 입력받는 것까지만 만들고 실행해 본다.

</details>

<details markdown="1">
<summary>힌트 2</summary>

- 조건에는 `i`가 아니라 입력받은 값을 쓴다.
- 조건이 참일 때 `count`에 1을 더한다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
count = 0
for i in range(5):
    hardness = float(input("경도: "))
    if hardness >= 60:
        count += 1
print(f"합격: {count}개")
```

</details>

---

## 📝 퀴즈

e캠퍼스 **시험 및 설문**에서 오늘 퀴즈를 제출하시오.

---

## 더 해보기

- **도전**: 1부터 100까지의 짝수만 더한 합을 구하시오. 결과는 2550이다.
- **교재**: [점프 투 파이썬 03-3 for문](https://wikidocs.net/22)
