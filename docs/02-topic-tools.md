# 02 topic観察とmessage型

## 目的

01で作った `/mission_status` topicを、ROS 2標準コマンドで観察します。

02のゴールは、次を説明できることです。

```text
/mission_status は std_msgs/msg/String 型のtopic
publisherが1つ動くと Publisher count が1になる
monitorやtopic echoが動くと Subscription count が増える
ros2 topic echo で流れているmessageの中身を見られる
ros2 topic hz でmessageの送信頻度を見られる
```

## 使うコマンド

```bash
ros2 topic list
ros2 topic info /mission_status
ros2 topic type /mission_status
ros2 interface show std_msgs/msg/String
ros2 topic echo /mission_status
ros2 topic hz /mission_status
```

## 前提

01のパッケージ `roboops_day1` を使います。

使うnodeは2つです。

```text
mission_status_publisher
mission_status_monitor
```

使うtopicは1つです。

```text
/mission_status
```

## ターミナル構成

この手順では3つのターミナルを使います。

```text
ターミナル1: publisherを動かし続ける
ターミナル2: topicを観察する
ターミナル3: monitorを動かす
```

`./start-ros-dev.bash` でコンテナを起動するのは最初の1回だけです。

新しいターミナルを開いたら、新しいコンテナを作るのではなく、起動済みの同じコンテナに入ります。

```bash
cd /Users/lee/roboops-twin
./enter-ros-dev.bash
```

もし `roboops_ros_dev is not running` と出た場合だけ、次を実行してから入り直します。

```bash
./start-ros-dev.bash
./enter-ros-dev.bash
```

コンテナに入った後は、毎回ROS 2環境を読み込みます。

```bash
source /opt/ros/humble/setup.bash
cd /workspace/roboops-twin/ros2_ws
source install/setup.bash
```

## 0. 古いnodeを止める

前回のpublisherやmonitorが残っていると、countが想定とズレます。

ターミナル1でコンテナに入ったあと、最初にこれを実行します。

```bash
pkill -f "[m]ission_status_publisher" || true
pkill -f "[m]ission_status_monitor" || true
```

確認します。

```bash
ros2 node list
```

`/mission_status_publisher` や `/mission_status_monitor` が出なければOKです。

もし `/mission_status` を確認すると、topicが存在しない状態になります。

```bash
ros2 topic info /mission_status
```

想定:

```text
Unknown topic '/mission_status'
```

## 1. ビルドする

ターミナル1で実行します。

```bash
cd /workspace/roboops-twin/ros2_ws
source /opt/ros/humble/setup.bash
colcon build --packages-select roboops_day1
source install/setup.bash
```

想定:

```text
Summary: 1 package finished
```

## 2. publisherを起動する

ターミナル1で実行します。

```bash
ros2 run roboops_day1 mission_status_publisher
```

このコマンドは実行し続けます。

想定:

```text
published: mission_id=M-0001;robot_id=amr_01;state=running;progress=10
published: mission_id=M-0002;robot_id=amr_01;state=running;progress=20
```

ターミナル1はそのままにします。

## 3. topic一覧を見る

Macでターミナル2を開き、同じコンテナに入ります。

```bash
cd /Users/lee/roboops-twin
./enter-ros-dev.bash
```

コンテナ内でROS 2環境を読み込みます。

```bash
source /opt/ros/humble/setup.bash
cd /workspace/roboops-twin/ros2_ws
source install/setup.bash
```

topic一覧を見ます。

```bash
ros2 topic list
```

想定:

```text
/mission_status
/parameter_events
/rosout
```

## 4. topic情報を見る

ターミナル2で実行します。

```bash
ros2 topic info /mission_status
```

publisherだけが動いている状態なので、想定は次です。

```text
Type: std_msgs/msg/String
Publisher count: 1
Subscription count: 0
```

意味:

```text
Type: topicに流れるmessage型
Publisher count: このtopicへ送っているnode数
Subscription count: このtopicを受け取っているnode数
```

## 5. message型を見る

ターミナル2で実行します。

```bash
ros2 topic type /mission_status
```

想定:

```text
std_msgs/msg/String
```

次に、そのmessage型の中身を見ます。

```bash
ros2 interface show std_msgs/msg/String
```

想定:

```text
string data
```

環境によっては、`string data` の前に非推奨に関するコメントが表示されることがあります。最後に `string data` が見えていればOKです。

つまり、`/mission_status` に流れているmessageは、`data` という文字列フィールドを1つ持っています。

## 6. messageの中身を見る

ターミナル2で実行します。

```bash
ros2 topic echo /mission_status
```

想定:

```text
data: mission_id=M-0001;robot_id=amr_01;state=running;progress=10
---
data: mission_id=M-0002;robot_id=amr_01;state=running;progress=20
---
```

`ros2 topic echo` は実行し続けるコマンドです。確認できたら `Ctrl-C` で止めます。

このコマンドを実行している間、`ros2 topic echo` 自体もsubscriberです。

そのため、別ターミナルで `ros2 topic info /mission_status` を見ると、一時的に次のようになります。

```text
Publisher count: 1
Subscription count: 1
```

`Ctrl-C` で `ros2 topic echo` を止めると、subscriberは消えます。

## 7. 送信頻度を見る

ターミナル2で実行します。

```bash
ros2 topic hz /mission_status
```

想定:

```text
average rate: 1.000
```

実際の数字は多少ズレます。

```text
0.9〜1.1 HzくらいならOK
```

`ros2 topic hz` も実行し続けるコマンドです。確認できたら `Ctrl-C` で止めます。

## 8. monitorを起動してsubscriberを増やす

Macでターミナル3を開き、同じコンテナに入ります。

```bash
cd /Users/lee/roboops-twin
./enter-ros-dev.bash
```

コンテナ内でROS 2環境を読み込みます。

```bash
source /opt/ros/humble/setup.bash
cd /workspace/roboops-twin/ros2_ws
source install/setup.bash
```

monitorを起動します。

```bash
ros2 run roboops_day1 mission_status_monitor
```

想定:

```text
observed: mission_id=M-0001;robot_id=amr_01;state=running;progress=10
```

ターミナル3はそのままにします。

## 9. subscriber数を確認する

ターミナル2で実行します。

```bash
ros2 topic info /mission_status
```

publisherとmonitorが1つずつ動いている状態なので、想定は次です。

```text
Type: std_msgs/msg/String
Publisher count: 1
Subscription count: 1
```

もし `Subscription count: 2` になっている場合は、どこかで `ros2 topic echo` や `ros2 topic hz` が動き続けている可能性があります。

もし `Publisher count: 2` になっている場合は、publisherを2回起動しています。

## 10. 止める

各ターミナルで `Ctrl-C` を押します。

止まったか確認したい場合は、どれか1つのターミナルで実行します。

```bash
ros2 node list
ros2 topic info /mission_status
```

想定:

```text
Unknown topic '/mission_status'
```

もし残っている場合は、次で止めます。

```bash
pkill -f "[m]ission_status_publisher" || true
pkill -f "[m]ission_status_monitor" || true
```

## 自動チェック

手順がうまくいかない場合は、Macのターミナルで次を実行します。

```bash
cd /Users/lee/roboops-twin
./02-auto-check.bash
```

この自動チェックでは、次を確認します。

```text
ROS 2環境
パッケージのビルド
/mission_status のtopic info
/mission_status のmessage型
topic echo
topic hz
publisher/subscriber通信
```

## 02の合格ライン

次を自分の言葉で説明できれば02は完了です。

1. `ros2 topic list` は何を見るコマンドか
2. `ros2 topic info /mission_status` の `Type` は何を表すか
3. `Publisher count` は何を表すか
4. `Subscription count` は何を表すか
5. `ros2 interface show std_msgs/msg/String` の `string data` は何を意味するか
6. `ros2 topic echo /mission_status` は何をしているか
7. `ros2 topic hz /mission_status` は何をしているか
