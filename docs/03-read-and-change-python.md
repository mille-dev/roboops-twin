# 03 Pythonコードを読んで1行変更する

## 目的

01と02では、ROS 2のnode/topicをコマンドから観察しました。

03では、表示されている文字列がPythonコードのどこから出ているかを読みます。

03のゴールは、次を説明できることです。

```text
ros2 run でどのPython関数が呼ばれるか
rclpy.init() は何を始めているか
Node は何を表しているか
create_publisher() は何を作っているか
create_timer() は何を定期実行しているか
message.data の文字列がtopicに流れていること
1行変更するとtopicに流れるmessageも変わること
```

## 使うファイル

読むファイルは主に2つです。

```text
ros2_ws/src/roboops_day1/setup.py
ros2_ws/src/roboops_day1/roboops_day1/mission_status_publisher.py
```

余裕があれば、subscriber側も読みます。

```text
ros2_ws/src/roboops_day1/roboops_day1/mission_status_monitor.py
```

## ターミナル構成

この手順では2つのターミナルを使います。

```text
ターミナル1: publisherを動かす
ターミナル2: topic echoでmessageを見る
```

コード編集はMac側のエディタで行います。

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

前回のpublisherやmonitorが残っていると、どのコードが動いているか分かりにくくなります。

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

## 1. まず現在の動きを確認する

ターミナル1でビルドします。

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

publisherを起動します。

```bash
ros2 run roboops_day1 mission_status_publisher
```

想定:

```text
published: mission_id=M-0001;robot_id=amr_01;state=running;progress=10
published: mission_id=M-0002;robot_id=amr_01;state=running;progress=20
```

ここではまだ止めません。

## 2. 別ターミナルでtopicの中身を見る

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

topicに流れているmessageを見ます。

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

確認できたら、ターミナル2の `ros2 topic echo` は `Ctrl-C` で止めます。

## 3. ros2 run からPythonコードまでの流れを見る

ターミナル1のpublisherも `Ctrl-C` で止めます。

まず `setup.py` を見ます。

```bash
sed -n '25,30p' src/roboops_day1/setup.py
```

想定:

```text
entry_points={
    'console_scripts': [
        'mission_status_publisher = roboops_day1.mission_status_publisher:main',
        'mission_status_monitor = roboops_day1.mission_status_monitor:main',
    ],
},
```

この行の意味:

```text
ros2 run roboops_day1 mission_status_publisher
  -> roboops_day1/mission_status_publisher.py の main() を呼ぶ
```

ここで重要なのは、`ros2 run` がいきなりtopicを作るのではないことです。

`ros2 run` は、登録されたPython関数を起動します。

topicを作るのは、そのPythonコードの中にある `create_publisher()` です。

## 4. publisherコードを下から読む

初心者のうちは、Pythonファイルを上から全部読むより、まず `main()` から読む方が分かりやすいです。

ターミナル1で実行します。

```bash
sed -n '28,37p' src/roboops_day1/roboops_day1/mission_status_publisher.py
```

想定:

```text
def main(args=None):
    rclpy.init(args=args)
    node = MissionStatusPublisher()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        rclpy.shutdown()
```

意味:

```text
rclpy.init()
  ROS 2のPythonクライアントを開始する

node = MissionStatusPublisher()
  自分で定義したnodeを作る

rclpy.spin(node)
  nodeを動かし続ける
  timerやsubscriptionのcallbackが呼ばれるように待ち続ける

node.destroy_node()
  nodeを片付ける

rclpy.shutdown()
  ROS 2のPythonクライアントを終了する
```

`spin` がないと、nodeを作ってすぐプログラムが終わります。

## 5. nodeが作られる部分を読む

次に `MissionStatusPublisher` の中を見ます。

```bash
sed -n '8,14p' src/roboops_day1/roboops_day1/mission_status_publisher.py
```

想定:

```text
class MissionStatusPublisher(Node):
    def __init__(self):
        super().__init__('mission_status_publisher')
        self.publisher = self.create_publisher(String, 'mission_status', 10)
        self.counter = itertools.count(1)
        self.timer = self.create_timer(1.0, self.publish_status)
```

意味:

```text
super().__init__('mission_status_publisher')
  /mission_status_publisher という名前のnodeを作る

self.create_publisher(String, 'mission_status', 10)
  std_msgs/msg/String 型のmessageを /mission_status topicへ送るpublisherを作る

itertools.count(1)
  1, 2, 3... と増える番号を作る

self.create_timer(1.0, self.publish_status)
  1秒ごとに self.publish_status を呼ぶ
```

ここで `/mission_status` topicがROS 2の通信グラフ上に見えるようになります。

## 6. messageを作ってpublishする部分を読む

次に、1秒ごとに呼ばれる処理を見ます。

```bash
sed -n '15,25p' src/roboops_day1/roboops_day1/mission_status_publisher.py
```

想定:

```text
def publish_status(self):
    sequence = next(self.counter)
    message = String()
    message.data = (
        f'mission_id=M-{sequence:04d};'
        f'robot_id=amr_01;'
        f'state=running;'
        f'progress={min(sequence * 10, 100)}'
    )
    self.publisher.publish(message)
    self.get_logger().info(f'published: {message.data}')
```

意味:

```text
sequence = next(self.counter)
  1, 2, 3... の番号を1つ取り出す

message = String()
  std_msgs/msg/String 型のmessageを作る

message.data = (...)
  topicに流す文字列を作る

self.publisher.publish(message)
  /mission_status topicへmessageを送る

self.get_logger().info(...)
  ターミナルに published: ... を表示する
```

`ros2 topic echo` で見えた `data:` の中身は、`message.data` に入れた文字列です。

ターミナル1に出る `published:` の中身も、同じ `message.data` です。

## 7. 1行だけ変更する

Mac側のエディタで次のファイルを開きます。

```text
/Users/lee/roboops-twin/ros2_ws/src/roboops_day1/roboops_day1/mission_status_publisher.py
```

まずは安全に、文字列だけを変更します。

変更前:

```python
f'robot_id=amr_01;'
```

変更後:

```python
f'robot_id=amr_02;'
```

ここでは他の行は触らないでください。

この変更で期待する差分は次です。

```text
変更前: robot_id=amr_01
変更後: robot_id=amr_02
```

## 8. 変更後にビルドし直す

ターミナル1で実行します。

```bash
cd /workspace/roboops-twin/ros2_ws
colcon build --packages-select roboops_day1
source install/setup.bash
```

想定:

```text
Summary: 1 package finished
```

Pythonの1行変更でも、この手順では必ずビルドし直します。

理由は、`ros2 run` が `install/` 側に登録された実行情報を使うためです。

## 9. 変更後のpublisherを起動する

ターミナル1で実行します。

```bash
ros2 run roboops_day1 mission_status_publisher
```

想定:

```text
published: mission_id=M-0001;robot_id=amr_02;state=running;progress=10
published: mission_id=M-0002;robot_id=amr_02;state=running;progress=20
```

`robot_id=amr_02` に変わっていれば、コード変更が実行結果に反映されています。

## 10. topic echoでも確認する

ターミナル2で実行します。

```bash
ros2 topic echo /mission_status
```

想定:

```text
data: mission_id=M-0001;robot_id=amr_02;state=running;progress=10
---
```

確認できたら、ターミナル2の `ros2 topic echo` は `Ctrl-C` で止めます。

ターミナル1のpublisherも `Ctrl-C` で止めます。

## 11. 元に戻す

学習用の変更なので、最後に `robot_id` を元に戻します。

Mac側のエディタで次に戻します。

```python
f'robot_id=amr_01;'
```

戻したら、ターミナル1で再ビルドします。

```bash
colcon build --packages-select roboops_day1
source install/setup.bash
```

最後にpublisherを起動して、元に戻ったことを確認します。

```bash
ros2 run roboops_day1 mission_status_publisher
```

想定:

```text
published: mission_id=M-0001;robot_id=amr_01;state=running;progress=10
```

確認できたら `Ctrl-C` で止めます。

## 12. monitor側も読む

余裕があれば、subscriber側も読みます。

```bash
sed -n '6,17p' src/roboops_day1/roboops_day1/mission_status_monitor.py
```

想定:

```text
class MissionStatusMonitor(Node):
    def __init__(self):
        super().__init__('mission_status_monitor')
        self.subscription = self.create_subscription(
            String,
            'mission_status',
            self.handle_status,
            10,
        )

    def handle_status(self, message):
        self.get_logger().info(f'observed: {message.data}')
```

意味:

```text
create_subscription(...)
  /mission_status topicを受け取るsubscriberを作る

self.handle_status
  messageを受け取ったときに呼ばれる関数

message.data
  publisher側で入れた文字列
```

## 自動チェック

手順がうまくいかない場合は、Macのターミナルで次を実行します。

```bash
cd /Users/lee/roboops-twin
./03-auto-check.bash
```

この自動チェックでは、次を確認します。

```text
ROS 2環境
パッケージのビルド
publisherコードの重要箇所
publisherの出力
topic echoの出力
```

自動チェックはソースコードを変更しません。

## 03の合格ライン

次を自分の言葉で説明できれば03は完了です。

1. `ros2 run roboops_day1 mission_status_publisher` は最終的にどの `main()` を呼ぶか
2. `rclpy.init()` は何を始めているか
3. `MissionStatusPublisher()` は何を作っているか
4. `create_publisher(String, 'mission_status', 10)` は何を作っているか
5. `create_timer(1.0, self.publish_status)` は何をしているか
6. `message.data` はどこに表示されるか
7. `self.publisher.publish(message)` は何をしているか
8. 1行変更したあと、なぜ `colcon build` と `source install/setup.bash` をするのか
