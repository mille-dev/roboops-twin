# 01 nodeとtopic

## 今日の目的

ROS 2の最初の考え方を理解します。

```text
node -> topic -> node
```

今日のゴールは、次の流れを説明できることです。

```text
mission_status_publisher が /mission_status にメッセージを送る
mission_status_monitor が /mission_status を受け取って表示する
```

## 用語

`node`

ROS 2上で動く1つのプログラムです。今回だとPythonプログラム1つがnodeです。

`topic`

node同士がデータを流すための通路です。

`publisher`

topicへメッセージを送るnodeです。

`subscriber`

topicからメッセージを受け取るnodeです。

`message type`

topicに流れるデータの型です。01では `std_msgs/msg/String` を使います。

## 環境を起動する

Macのターミナルで実行します。

```bash
cd /Users/lee/roboops-twin
./start-ros-dev.bash
./enter-ros-dev.bash
```

コンテナの中に入ったら、ROS 2を使える状態にします。

```bash
source /opt/ros/humble/setup.bash
cd /workspace/roboops-twin/ros2_ws
source install/setup.bash
```

この手順では、複数のターミナルを使います。

```text
ターミナル1: publisherを動かし続ける
ターミナル2: topicを観察する、またはmonitorを動かす
ターミナル3: monitor起動後にtopic infoを見る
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

## ROS 2の確認

```bash
ros2 --help
ros2 topic list
ros2 node list
```

最初から見えるtopicはだいたい次の2つです。

```text
/parameter_events
/rosout
```

## ビルドする

```bash
cd /workspace/roboops-twin/ros2_ws
source /opt/ros/humble/setup.bash
colcon build --packages-select roboops_day1
source install/setup.bash
```

## publisherを起動する

1つ目のターミナルで実行します。

```bash
ros2 run roboops_day1 mission_status_publisher
```

次のようなログが出ればOKです。

```text
published: mission_id=M-0001;robot_id=amr_01;state=running;progress=10
published: mission_id=M-0002;robot_id=amr_01;state=running;progress=20
```

これは、`mission_status_publisher` が `/mission_status` というtopicにメッセージを流している状態です。

## ROS 2標準コマンドで観察する

Macで2つ目のターミナルを開きます。

2つ目のターミナルから、起動済みの同じコンテナに入ります。

```bash
cd /Users/lee/roboops-twin
./enter-ros-dev.bash
```

コンテナに入ったら、ROS 2環境を読み込みます。

```bash
source /opt/ros/humble/setup.bash
cd /workspace/roboops-twin/ros2_ws
source install/setup.bash
```

node一覧を見ます。

```bash
ros2 node list
```

topic一覧を見ます。

```bash
ros2 topic list
```

`/mission_status` の情報を見ます。

```bash
ros2 topic info /mission_status
```

publisherだけが動いている場合、だいたい次のように出ます。

```text
Type: std_msgs/msg/String
Publisher count: 1
Subscription count: 0
```

topicに流れている中身を見ます。

```bash
ros2 topic echo /mission_status
```

次のように表示されればOKです。

```text
data: mission_id=M-0001;robot_id=amr_01;state=running;progress=10
```

`ros2 topic echo` は実行し続けるコマンドです。確認できたら `Ctrl-C` で止めます。

## monitorを起動する

2つ目のターミナルで実行します。

```bash
ros2 run roboops_day1 mission_status_monitor
```

次のようなログが出ればOKです。

```text
observed: mission_id=M-0001;robot_id=amr_01;state=running;progress=10
```

これは、`mission_status_monitor` が `/mission_status` を受け取れている状態です。

この状態では、ターミナル1でpublisher、ターミナル2でmonitorが動き続けています。

次に、Macで3つ目のターミナルを開きます。

3つ目のターミナルから、同じコンテナに入ります。

```bash
cd /Users/lee/roboops-twin
./enter-ros-dev.bash
```

コンテナに入ったら、ROS 2環境を読み込みます。

```bash
source /opt/ros/humble/setup.bash
cd /workspace/roboops-twin/ros2_ws
source install/setup.bash
```

3つ目のターミナルで次を実行します。

```bash
ros2 topic info /mission_status
```

次のようになります。

```text
Type: std_msgs/msg/String
Publisher count: 1
Subscription count: 1
```

## 止める

各ターミナルで `Ctrl-C` を押します。

## 自動チェック

手順がうまくいかない場合は、自動チェックを実行します。

```bash
cd /Users/lee/roboops-twin
./01-auto-check.bash
```

これで、ビルドとpublisher/subscriber通信をまとめて確認できます。

## 01の合格ライン

次を自分の言葉で説明できれば01は完了です。

1. nodeとは何か
2. topicとは何か
3. publisherとは何か
4. subscriberとは何か
5. `/mission_status` には何が流れているか
6. `mission_status_publisher` は何をしているか
7. `mission_status_monitor` は何をしているか
