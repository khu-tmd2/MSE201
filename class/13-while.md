---
layout: default
title: 13. while과 break
parent: 1부. 제어문과 자료형
nav_order: 13
---

# 13. while과 break

{: .highlight }
**오늘의 목표**: `while`로 조건이 참인 동안 반복하고, `break`로 반복을 끝낸다.

---

## 필요한 이유

`for`는 반복할 횟수를 미리 알 때 쓴다. "온도가 50도 아래로 내려갈 때까지", "사용자가 그만둘 때까지"처럼 횟수를 모를 때는 `while`을 쓴다.

---

## 🛠️ 기본 문법

```text
while 조건:
    조건이 참인 동안 반복할 코드
```

1. 조건을 확인한다.
2. 참이면 들여쓴 코드를 실행하고 1로 돌아간다.
3. 거짓이면 반복을 끝낸다.

| | `for` | `while` |
|:-------|:-------|:-------|
| 쓰는 때 | 횟수나 꺼낼 값이 정해져 있을 때 | 끝나는 조건만 알 때 |
| 변수의 변화 | 저절로 다음 값으로 바뀜 | **직접 바꿔야 함** |

---

## 첫 번째 while 문

```python
count = 3
while count > 0:
    print(count)
    count = count - 1
print("발사")
```
> {: .result .fs-3 }
> > 3  
> > 2  
> > 1  
> > 발사

| 확인 | `count`의 값 | `count > 0` | 출력 | 바뀐 `count` |
|:-------|:-------|:-------|:-------|:-------|
| 1번째 | `3` | `True` | 3 | `2` |
| 2번째 | `2` | `True` | 2 | `1` |
| 3번째 | `1` | `True` | 1 | `0` |
| 4번째 | `0` | `False` | 반복 종료 | |

`count = count - 1`은 `count -= 1`로 짧게 쓸 수 있다.

{: .warning }
> **조건이 거짓이 되지 않으면 반복이 끝나지 않는다.**
> - `count = count - 1`을 빠뜨리면 3이 끝없이 출력된다.
> - 멈추는 방법: Shell 창을 누르고 Ctrl + C, 또는 Thonny의 빨간 정지 버튼

---

## 반복 끝내기: break

`break`를 만나면 반복을 바로 끝낸다. `while True:`는 조건이 항상 참이므로 `break`를 만날 때까지 반복한다.

```python
temperature = 80
while True:
    print(f"현재 온도: {temperature}도")
    if temperature >= 100:
        print("가열 중지")
        break
    temperature += 10
```
> {: .result .fs-3 }
> > 현재 온도: 80도  
> > 현재 온도: 90도  
> > 현재 온도: 100도  
> > 가열 중지

---

## 🤔 출력 예측

실행하기 전에 출력값을 예측해 보시오.

```python
n = 100
while n > 20:
    n = n / 2
    print(n)
```

<details markdown="1">
<summary>결과 보기</summary>

> {: .result .fs-3 }
> > 50.0  
> > 25.0  
> > 12.5

- `/`의 결과는 항상 실수이므로 50이 아니라 50.0이다.
- 25.0은 20보다 크므로 한 번 더 반복한다.
- 조건은 반복을 시작할 때만 확인한다. 12.5가 된 뒤에도 `print(n)`까지 실행하고 끝난다.

</details>

---

## ⚠️ 자주 만나는 오류

| 오류 메시지 | 원인 | 고치는 법 |
|:-------|:-------|:-------|
| `SyntaxError: 'break' outside loop` | `break`가 반복문 밖에 있음 | 들여쓰기 확인하기 |
| `KeyboardInterrupt` | Ctrl + C로 직접 멈춤 | 오류가 아님 |

오류 메시지 없이 결과만 틀리는 경우도 있다.

| 잘못 쓴 코드 | 문제 | 고치는 법 |
|:-------|:-------|:-------|
| 변수를 바꾸는 줄이 없음 | 반복이 끝나지 않음 | 반복 안에서 변수 바꾸기 |
| 변수를 바꾸는 줄을 들여쓰지 않음 | 반복이 끝나지 않음 | `while` 안으로 들여쓰기 |

---

## ✍️ 실습

Thonny에서 새 파일을 만들고 직접 입력하시오.

### **실습 1. 따라 하기: 카운트다운**

1. 아래 코드를 입력하고 실행하시오.
2. 10부터 시작하도록 고치시오.
3. 2씩 줄어들도록 고치시오.

```python
count = 5
while count > 0:
    print(f"{count}초 전")
    count -= 1
print("발사")
```
> {: .result .fs-3 }
> > 5초 전  
> > 4초 전  
> > 3초 전  
> > 2초 전  
> > 1초 전  
> > 발사

### **실습 2. 조금 바꾸기: exit를 입력하면 끝내기**

아래 코드는 입력한 원소를 출력하는 일을 끝없이 반복한다. 코드를 고쳐, **`exit`를 입력하면** "종료"를 출력하고 끝나게 하시오.

```python
while True:
    name = input("원소: ")
    print(f"입력한 원소: {name}")
```

고친 뒤의 출력은 다음과 같다.

> {: .result .fs-3 }
> > 원소: Fe  
> > 입력한 원소: Fe  
> > 원소: Cu  
> > 입력한 원소: Cu  
> > 원소: exit  
> > 종료

<details markdown="1">
<summary>힌트</summary>

- 입력받은 바로 다음에 `if`로 확인한다.
- 문자열을 비교하므로 `"exit"`에는 따옴표가 필요하다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
while True:
    name = input("원소: ")
    if name == "exit":
        print("종료")
        break
    print(f"입력한 원소: {name}")
```

</details>

### **실습 3. 혼자 쓰기: 업다운 게임**

컴퓨터가 고른 1부터 100 사이의 정수를 맞히는 게임을 만드시오. 맞힐 때까지 입력받고, 맞히면 몇 번 만에 맞혔는지 출력한다.

아래 두 줄로 시작한다. 무작위로 정수를 하나 뽑아 `secret`에 저장하는 코드이다.

```python
import random
secret = random.randint(1, 100)
```

정답이 37일 때의 출력은 다음과 같다.

> {: .result .fs-3 }
> > 숫자: 50  
> > 더 작은 수  
> > 숫자: 25  
> > 더 큰 수  
> > 숫자: 37  
> > 정답! 3번 만에 맞힘

<details markdown="1">
<summary>힌트 1</summary>

- `while True:` 안에서 숫자를 입력받는다. 정수로 바꿔야 한다.
- 입력받을 때마다 `count`에 1을 더한다. `count = 0`은 `while` 앞에 쓴다.

</details>

<details markdown="1">
<summary>힌트 2</summary>

- 정답과 같음, 정답보다 작음, 정답보다 큼의 세 갈래이다. `if`, `elif`, `else`를 쓴다.
- 정답이면 결과를 출력하고 `break`로 끝낸다.

</details>

<details markdown="1">
<summary>예시 풀이</summary>

```python
import random
secret = random.randint(1, 100)

count = 0
while True:
    guess = int(input("숫자: "))
    count += 1
    if guess == secret:
        print(f"정답! {count}번 만에 맞힘")
        break
    elif guess < secret:
        print("더 큰 수")
    else:
        print("더 작은 수")
```

</details>

---

## 📝 퀴즈

e캠퍼스 **시험 및 설문**에서 오늘 퀴즈를 제출하시오.

---

## 더 해보기

- **도전**: 업다운 게임의 기회를 7번으로 제한하시오. 7번 안에 맞히지 못하면 정답을 알려주고 끝낸다.
- **교재**: [점프 투 파이썬 03-2 while문](https://wikidocs.net/21)
