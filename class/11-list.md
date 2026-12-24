---
layout: default
title: 11. 리스트
parent: 1부. 제어문과 자료형
nav_order: 11
---

# 11. 리스트

{: .highlight }
**오늘의 목표**: 여러 값을 리스트에 담고, `for`로 하나씩 꺼내 처리한다.

---

## 필요한 이유

측정값이 100개이면 변수도 100개가 필요하다. 리스트를 쓰면 변수 하나에 여러 값을 순서대로 담을 수 있다. 지난 시간에 본 `split()`의 결과가 리스트이다.

```python
elements = "Fe Cu Al".split()
print(elements)
print(type(elements))
```
> {: .result .fs-3 }
> > [\'Fe\', \'Cu\', \'Al\']  
> > &lt;class \'list\'&gt;

---

## 🛠️ 기본 문법

```text
변수 = [값1, 값2, 값3]
```

| 부분 | 뜻 |
|:-------|:-------|
| `[ ]` | 리스트의 시작과 끝 |
| `,` | 값과 값 사이 구분 |
| `[]` | 빈 리스트 |

문자열과 마찬가지로 인덱스는 **0부터** 시작한다.

| 하고 싶은 일 | 코드 | 결과 (`data = [10, 20, 30]`) |
|:-------|:-------|:-------|
| 하나 꺼내기 | `data[0]` | `10` |
| 마지막 값 꺼내기 | `data[-1]` | `30` |
| 여러 개 잘라내기 | `data[0:2]` | `[10, 20]` |
| 개수 세기 | `len(data)` | `3` |
| 값 바꾸기 | `data[1] = 50` | `[10, 50, 30]` |
| 끝에 추가하기 | `data.append(40)` | `[10, 20, 30, 40]` |

---

## 첫 번째 리스트

```python
temps = [25, 100, 300]
temps[0] = 20
temps.append(500)
print(temps)
print(f"개수: {len(temps)}")
```
> {: .result .fs-3 }
> > [20, 100, 300, 500]  
> > 개수: 4

문자열과 달리 리스트는 값을 바꾸거나 추가할 수 있다.

---

## 하나씩 꺼내기

지난 시간처럼 인덱스로 꺼낼 수 있다.

```python
metals = ["Al", "Fe", "Cu"]
for i in range(len(metals)):
    print(metals[i])
```
> {: .result .fs-3 }
> > Al  
> > Fe  
> > Cu

`in` 뒤에 리스트를 바로 쓰면 더 짧다. 인덱스가 아니라 **값**이 차례로 나온다.

```python
metals = ["Al", "Fe", "Cu"]
for x in metals:
    print(x)
```
> {: .result .fs-3 }
> > Al  
> > Fe  
> > Cu

| 반복 | `x`의 값 | 실행되는 코드 | 출력 |
|:-------|:-------|:-------|:-------|
| 1번째 | `"Al"` | `print("Al")` | Al |
| 2번째 | `"Fe"` | `print("Fe")` | Fe |
| 3번째 | `"Cu"` | `print("Cu")` | Cu |

---

## 🤔 출력 예측

실행하기 전에 출력값을 예측해 보시오.

```python
data = [10, 20, 30]
data[1] = 50
data.append(40)
print(data)
print(data[2])
print(len(data))
```

<details markdown="1">
<summary>결과 보기</summary>

> {: .result .fs-3 }
> > [10, 50, 30, 40]  
> > 30  
> > 4

- `data[1]`은 두 번째 값이므로 20이 50으로 바뀐다.
- `append()`는 항상 맨 끝에 추가한다.
- 값은 4개이지만 마지막 인덱스는 3이다.

</details>

---

## ⚠️ 자주 만나는 오류

| 오류 메시지 | 원인 | 고치는 법 |
|:-------|:-------|:-------|
| `IndexError: list index out of range` | 없는 인덱스를 씀. 값이 3개이면 마지막 인덱스는 2 | `len()`으로 개수 확인하기 |
| `AttributeError: 'str' object has no attribute 'append'` | 리스트가 아니라 문자열에 추가하려 함 | `type()`으로 자료형 확인하기 |

오류 메시지 없이 결과만 틀리는 경우도 있다.

| 잘못 쓴 코드 | 문제 | 고치는 법 |
|:-------|:-------|:-------|
| `data = data.append(40)` | `data`가 `None`(값 없음)이 됨 | `data.append(40)`만 쓰기 |
| `for x in data:` 안에서 `data[x]`를 씀 | `x`는 인덱스가 아니라 값 | `x`를 그대로 쓰기 |

---

## ✍️ 실습

Thonny에서 새 파일을 만들고 직접 입력하시오.

### **실습 1. 따라 하기: 금속 목록**

1. 아래 코드를 입력하고 실행하시오.
2. `for` 앞에서 `append()`로 금속을 두 개 추가하시오.
3. 첫 번째 금속을 `"Mg"`로 바꾸시오.

```python
metals = ["Al", "Fe", "Cu"]
for x in metals:
    print(f"금속: {x}")
```
> {: .result .fs-3 }
> > 금속: Al  
> > 금속: Fe  
> > 금속: Cu

### **실습 2. 조금 바꾸기: 측정값의 평균**

아래 코드는 측정값을 하나씩 출력한다. 코드를 고쳐 **평균**을 소수점 둘째 자리까지 출력하시오.

```python
data = [10.2, 10.5, 10.1, 10.4]
for x in data:
    print(x)
```

고친 뒤의 출력은 다음과 같다.

> {: .result .fs-3 }
> > 평균: 10.30

<details markdown="1">
<summary>힌트</summary>

- 8회의 합계 구하기와 모양이 같다. `total`을 0으로 시작하고 `x`를 더한다.
- 합계를 개수로 나눈다. 개수는 `len(data)`이다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
data = [10.2, 10.5, 10.1, 10.4]
total = 0
for x in data:
    total += x
average = total / len(data)
print(f"평균: {average:.2f}")
```

</details>

### **실습 3. 혼자 쓰기: 녹는점이 높은 금속의 개수**

금속 다섯 개의 녹는점이 리스트에 들어 있다. 1000도 이상인 금속의 개수를 출력하시오.

- 녹는점: 660, 1538, 1085, 232, 1668

> {: .result .fs-3 }
> > 1000도 이상: 3개

<details markdown="1">
<summary>힌트 1</summary>

- 녹는점을 리스트 `points`에 담고 `for x in points:`로 꺼낸다.

</details>

<details markdown="1">
<summary>힌트 2</summary>

- 9회의 개수 세기와 모양이 같다.
- 조건은 `x >= 1000`이다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
points = [660, 1538, 1085, 232, 1668]
count = 0
for x in points:
    if x >= 1000:
        count += 1
print(f"1000도 이상: {count}개")
```

</details>

---

## 📝 퀴즈

e캠퍼스 **시험 및 설문**에서 오늘 퀴즈를 제출하시오.

---

## 더 해보기

- **도전**: 빈 리스트를 만들고, 측정값 5개를 하나씩 입력받아 `append()`로 모은 뒤 리스트를 출력하시오.
- **교재**: [점프 투 파이썬 02-3 리스트 자료형](https://wikidocs.net/14)
