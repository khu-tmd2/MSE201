---
layout: default
title: 12. 딕셔너리
parent: 1부. 제어문과 자료형
nav_order: 12
---

# 12. 딕셔너리

{: .highlight }
**오늘의 목표**: 이름과 값을 짝지어 저장하고, 이름으로 값을 찾는다.

---

## 필요한 이유

금속의 녹는점을 리스트 `[660, 1538, 1085]`에 담으면 어느 값이 철의 녹는점인지 알 수 없다. 딕셔너리는 `"Fe"`와 `1538`을 짝지어 저장하므로, 번호 대신 이름으로 값을 찾을 수 있다.

---

## 🛠️ 기본 문법

```text
변수 = {키1: 값1, 키2: 값2}
```

| 부분 | 뜻 |
|:-------|:-------|
| `{ }` | 딕셔너리의 시작과 끝 |
| 키 | 값을 찾을 때 쓰는 이름. 같은 키는 하나만 존재 |
| `:` | 키와 값을 짝짓는 표시 |
| `,` | 짝과 짝 사이 구분 |

| 하고 싶은 일 | 코드 |
|:-------|:-------|
| 값 찾기 | `melting["Fe"]` |
| 추가하기 | `melting["Ti"] = 1668` |
| 값 바꾸기 | `melting["Fe"] = 1540` |
| 키가 있는지 확인 | `"Fe" in melting` |
| 짝의 개수 | `len(melting)` |

추가하기와 바꾸기는 모양이 같다. 없는 키이면 추가되고, 있는 키이면 값이 바뀐다.

---

## 첫 번째 딕셔너리

```python
melting = {"Al": 660, "Fe": 1538, "Cu": 1085}
print(type(melting))
print(melting["Fe"])

melting["Ti"] = 1668
print(len(melting))
```
> {: .result .fs-3 }
> > &lt;class \'dict\'&gt;  
> > 1538  
> > 4

| | 리스트 | 딕셔너리 |
|:-------|:-------|:-------|
| 기호 | `[ ]` | `{ }` |
| 값을 찾는 방법 | 순서 번호 `data[0]` | 키 `melting["Fe"]` |
| 알맞은 데이터 | 순서대로 측정한 값 | 이름마다 값이 있는 표 |

---

## 키가 있는지 확인: in

없는 키로 값을 찾으면 오류가 난다. `in`으로 먼저 확인하면 오류를 막을 수 있다. 결과는 `True` 또는 `False`이다.

```python
melting = {"Al": 660, "Fe": 1538, "Cu": 1085}
name = "Ag"

if name in melting:
    print(melting[name])
else:
    print("자료 없음")
```
> {: .result .fs-3 }
> > 자료 없음

---

## 하나씩 꺼내기

`for`에 딕셔너리를 쓰면 **키**가 차례로 나온다. 값은 키로 찾는다.

```python
melting = {"Al": 660, "Fe": 1538, "Cu": 1085}
for name in melting:
    print(f"{name}: {melting[name]}도")
```
> {: .result .fs-3 }
> > Al: 660도  
> > Fe: 1538도  
> > Cu: 1085도

| 반복 | `name`의 값 | `melting[name]` | 출력 |
|:-------|:-------|:-------|:-------|
| 1번째 | `"Al"` | `660` | Al: 660도 |
| 2번째 | `"Fe"` | `1538` | Fe: 1538도 |
| 3번째 | `"Cu"` | `1085` | Cu: 1085도 |

---

## 🤔 출력 예측

실행하기 전에 출력값을 예측해 보시오.

```python
number = {"H": 1, "He": 2}
number["Li"] = 3
number["H"] = 100
print(len(number))
print(number["H"])
print("C" in number)
```

<details markdown="1">
<summary>결과 보기</summary>

> {: .result .fs-3 }
> > 3  
> > 100  
> > False

- `"Li"`는 없는 키이므로 추가된다.
- `"H"`는 이미 있는 키이므로 값만 바뀐다. 개수는 늘지 않는다.

</details>

---

## ⚠️ 자주 만나는 오류

| 오류 메시지 | 원인 | 고치는 법 |
|:-------|:-------|:-------|
| `KeyError: 'Ag'` | 없는 키로 값을 찾음 | `in`으로 먼저 확인하기 |
| `KeyError: 0` | 리스트처럼 순서 번호로 찾음 | 키로 찾기 |
| `NameError: name 'Fe' is not defined` | 키에 따옴표가 없음 | `melting["Fe"]`로 쓰기 |
| `SyntaxError: invalid syntax. Perhaps you forgot a comma?` | 짝 사이에 쉼표가 없음 | `,` 넣기 |

---

## ✍️ 실습

Thonny에서 새 파일을 만들고 직접 입력하시오.

### **실습 1. 따라 하기: 녹는점 표**

1. 아래 코드를 입력하고 실행하시오.
2. 티타늄(`"Ti"`, 1668도)을 추가하시오.
3. 티타늄의 녹는점을 출력하시오.

```python
melting = {"Al": 660, "Fe": 1538, "Cu": 1085}
print(f"철의 녹는점: {melting['Fe']}도")
```
> {: .result .fs-3 }
> > 철의 녹는점: 1538도

f-string 안에서 키를 쓸 때는 바깥과 다른 작은따옴표를 쓴다.

### **실습 2. 조금 바꾸기: 녹는점 검색**

아래 코드는 표에 없는 금속을 입력하면 `KeyError`가 난다. 코드를 고쳐, 없는 금속이면 **"자료 없음"** 을 출력하시오.

```python
melting = {"Al": 660, "Fe": 1538, "Cu": 1085}
name = input("금속 기호: ")
print(f"{melting[name]}도")
```

고친 뒤의 출력은 다음과 같다.

> {: .result .fs-3 }
> > 금속 기호: Cu  
> > 1085도

> {: .result .fs-3 }
> > 금속 기호: Ag  
> > 자료 없음

<details markdown="1">
<summary>힌트</summary>

- 값을 찾기 전에 `if name in melting:`으로 확인한다.
- 없을 때 할 일은 `else`에 쓴다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
melting = {"Al": 660, "Fe": 1538, "Cu": 1085}
name = input("금속 기호: ")
if name in melting:
    print(f"{melting[name]}도")
else:
    print("자료 없음")
```

</details>

### **실습 3. 혼자 쓰기: 고온에서 쓸 금속 고르기**

아래 다섯 금속의 녹는점을 딕셔너리에 저장하고, 녹는점이 1000도 이상인 금속만 출력하시오.

| 금속 | Al | Fe | Cu | Sn | Ti |
|:-------|:-------|:-------|:-------|:-------|:-------|
| 녹는점 | 660 | 1538 | 1085 | 232 | 1668 |

> {: .result .fs-3 }
> > Fe: 1538도  
> > Cu: 1085도  
> > Ti: 1668도

<details markdown="1">
<summary>힌트 1</summary>

- 먼저 `for name in melting:`으로 다섯 개를 모두 출력해 본다.

</details>

<details markdown="1">
<summary>힌트 2</summary>

- `name`은 키이므로 1000과 비교할 수 없다. `melting[name]`을 비교한다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
melting = {"Al": 660, "Fe": 1538, "Cu": 1085, "Sn": 232, "Ti": 1668}
for name in melting:
    if melting[name] >= 1000:
        print(f"{name}: {melting[name]}도")
```

</details>

---

## 📝 퀴즈

e캠퍼스 **시험 및 설문**에서 오늘 퀴즈를 제출하시오.

---

## 더 해보기

- **도전**: 실습 3의 표에서 녹는점이 가장 높은 금속의 이름을 출력하시오. 지금까지 본 것 중 가장 높은 값을 변수에 저장해 두고, 더 높은 값이 나오면 바꾼다.
- **교재**: [점프 투 파이썬 02-5 딕셔너리 자료형](https://wikidocs.net/16)
