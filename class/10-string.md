---
layout: default
title: 10. 문자열
parent: 1부. 제어문과 자료형
nav_order: 10
---

# 10. 문자열

{: .highlight }
**오늘의 목표**: 문자열에서 원하는 글자를 꺼내고 잘라낸다.

---

## 필요한 이유

시료 번호 `"Fe-2027-015"`에는 원소, 연도, 순번이 함께 들어 있다. 이 가운데 연도만 필요하면 문자열에서 그 부분만 잘라내야 한다.

---

## 문자열이란

따옴표로 묶은 글자를 **문자열**이라고 한다. 자료형의 이름은 `str`이다.

```python
sample = "Fe-2027"
print(type(sample))
print(len(sample))
```
> {: .result .fs-3 }
> > &lt;class \'str\'&gt;  
> > 7

`len()`은 글자 수를 센다. `-`와 빈칸도 한 글자로 센다.

---

## 🛠️ 기본 문법

<style>.index-table th, .index-table td { min-width: 0; }</style>

문자열의 글자에는 앞에서부터 번호가 붙어 있다. 이 번호를 **인덱스**라고 하며, **0부터 시작한다**.

| 글자 | `F` | `e` | `-` | `2` | `0` | `2` | `7` |
|:-------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|
| 인덱스 | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
{: .index-table }

```text
문자열[인덱스]        한 글자 꺼내기 (인덱싱)
문자열[시작:끝]       여러 글자 잘라내기 (슬라이싱)
```

| 코드 | 뜻 | 결과 (`sample = "Fe-2027"`) |
|:-------|:-------|:-------|
| `sample[0]` | 첫 번째 글자 | `F` |
| `sample[-1]` | 마지막 글자 | `7` |
| `sample[0:2]` | 0번부터 2번 **전까지** | `Fe` |
| `sample[3:]` | 3번부터 끝까지 | `2027` |
| `sample[:2]` | 처음부터 2번 전까지 | `Fe` |

끝 번호는 포함되지 않는다. `range(시작, 끝)`과 같다.

---

## 첫 번째 예제

```python
sample = "Fe-2027"
element = sample[0:2]
year = sample[3:]
print(f"원소: {element}")
print(f"연도: {year}")
print(type(year))
```
> {: .result .fs-3 }
> > 원소: Fe  
> > 연도: 2027  
> > &lt;class \'str\'&gt;

{: .important }
> **잘라낸 값도 문자열이다.**
> - `year`는 숫자처럼 보이지만 자료형은 `str`이다.
> - 계산하려면 `int(year)`로 바꿔야 한다.

---

## 한 글자씩 꺼내기

7회에 배운 `for`와 `range()`로 인덱스를 0부터 차례로 바꾼다. `len(word)`가 3이면 `range(3)`은 0, 1, 2를 꺼낸다.

```python
word = "MSE"
for i in range(len(word)):
    print(i, word[i])
```
> {: .result .fs-3 }
> > 0 M  
> > 1 S  
> > 2 E

---

## 문자열 나누기: split()

`split()`은 문자열을 빈칸을 기준으로 나눈다. 괄호 안에 기호를 쓰면 그 기호를 기준으로 나눈다.

```python
print("Fe Cu Al".split())
print("Fe-2027-015".split("-"))
```
> {: .result .fs-3 }
> > [\'Fe\', \'Cu\', \'Al\']  
> > [\'Fe\', \'2027\', \'015\']

결과에 대괄호 `[ ]`가 붙어 있다. 여러 값을 순서대로 담은 **리스트**이며, 다음 시간에 배운다.

---

## 🤔 출력 예측

실행하기 전에 출력값을 예측해 보시오.

```python
code = "A123"
print(code[1])
print(code[1:3])
print(code[1] + code[2])
```

<details markdown="1">
<summary>결과 보기</summary>

> {: .result .fs-3 }
> > 1  
> > 12  
> > 12

- 인덱스는 0부터 시작하므로 `code[1]`은 두 번째 글자이다.
- `code[1:3]`은 1번과 2번 글자이다. 3번은 포함되지 않는다.
- `code[1] + code[2]`는 문자열끼리 더한 것이므로 3이 아니라 `12`이다.

</details>

---

## ⚠️ 자주 만나는 오류

| 오류 메시지 | 원인 | 고치는 법 |
|:-------|:-------|:-------|
| `IndexError: string index out of range` | 없는 인덱스를 씀. 글자가 3개이면 마지막 인덱스는 2 | 인덱스 확인하기 |
| `TypeError: 'str' object does not support item assignment` | `word[0] = "A"`처럼 글자 하나를 바꾸려 함 | 문자열의 글자는 바꿀 수 없음. 새 문자열 만들기 |
| `NameError: name 'A' is not defined` | `code[0] == A`처럼 따옴표가 없음 | `"A"`로 쓰기 |

---

## ✍️ 실습

Thonny에서 새 파일을 만들고 직접 입력하시오.

### **실습 1. 따라 하기: 시료 번호 잘라내기**

1. 아래 코드를 입력하고 실행하시오.
2. 순번 `015`를 잘라내 출력하는 코드를 추가하시오.

```python
sample = "Fe-2027-015"
element = sample[0:2]
year = sample[3:7]
print(f"원소: {element}")
print(f"연도: {year}")
```
> {: .result .fs-3 }
> > 원소: Fe  
> > 연도: 2027

### **실습 2. 조금 바꾸기: 첫 글자로 분류하기**

시료 번호가 `M`으로 시작하면 금속, 그 밖의 글자로 시작하면 세라믹이다. 아래 코드는 첫 글자만 출력한다. 코드를 고쳐 **금속인지 세라믹인지** 출력하시오.

```python
sample = input("시료 번호: ")
print(sample[0])
```

고친 뒤의 출력은 다음과 같다.

> {: .result .fs-3 }
> > 시료 번호: M17  
> > 금속

> {: .result .fs-3 }
> > 시료 번호: C05  
> > 세라믹

<details markdown="1">
<summary>힌트</summary>

- `print(sample[0])` 대신 `if`와 `else`를 쓴다.
- 글자를 비교할 때도 `==`를 쓴다. `M`에는 따옴표가 필요하다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
sample = input("시료 번호: ")
if sample[0] == "M":
    print("금속")
else:
    print("세라믹")
```

</details>

### **실습 3. 혼자 쓰기: 불량 개수 세기**

시료 8개의 검사 결과가 문자열 `"OXOOXOOX"`에 들어 있다. `O`는 합격, `X`는 불량이다. 한 글자씩 확인해 불량의 개수를 출력하시오.

> {: .result .fs-3 }
> > 불량: 3개

<details markdown="1">
<summary>힌트 1</summary>

- `for i in range(len(result)):`로 인덱스를 하나씩 꺼낸다.
- 먼저 한 글자씩 출력해 본다.

</details>

<details markdown="1">
<summary>힌트 2</summary>

- 9회의 개수 세기와 모양이 같다. `count`를 0으로 시작한다.
- 조건은 `result[i] == "X"`이다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
result = "OXOOXOOX"
count = 0
for i in range(len(result)):
    if result[i] == "X":
        count += 1
print(f"불량: {count}개")
```

</details>

---

## 📝 퀴즈

e캠퍼스 **시험 및 설문**에서 오늘 퀴즈를 제출하시오.

---

## 더 해보기

- **도전**: 실습 3의 코드를 고쳐, 불량인 시료가 몇 번째인지 모두 출력하시오. 결과는 2번째, 5번째, 8번째이다.
- **교재**: [점프 투 파이썬 02-2 문자열 자료형](https://wikidocs.net/13)
