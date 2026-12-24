# 리스트와 문자열에서 꺼내기 (초안)

예전 09회 `for` 페이지에서 떼어 둔 내용. 사이트에는 나오지 않는다.
11회(리스트), 14회(조합) 페이지를 만들 때 쓰고, 다 옮기면 이 파일을 지운다.

## 11회: 설명 끝에 짧게 소개

7회에 배운 방법:

```python
elements = ["Al", "Fe", "Cu", "Ti"]

for i in range(len(elements)):
    print(elements[i])
```

더 짧은 방법:

```python
elements = ["Al", "Fe", "Cu", "Ti"]

for x in elements:
    print(x)
```

| 반복 | `x`의 값 | 실행되는 코드 | 출력 |
|:-------|:-------|:-------|:-------|
| 1번째 | `"Al"` | `print("Al")` | Al |
| 2번째 | `"Fe"` | `print("Fe")` | Fe |
| 3번째 | `"Cu"` | `print("Cu")` | Cu |
| 4번째 | `"Ti"` | `print("Ti")` | Ti |

## 11회 실습 후보

따라 하기: 출력한 뒤 금속을 두 개 더 넣고 다시 실행

```python
metals = ["Al", "Fe", "Cu"]

for m in metals:
    print(f"금속: {m}")
```

조금 바꾸기: 한 줄을 고쳐 켈빈으로 (결과 273, 298, 373)

```python
temps = [0, 25, 100]

for t in temps:
    print(t)
```

## 14회 또는 찾아보기: 문자열에서 글자 꺼내기

```python
for c in "MSE":
    print(c)
```
