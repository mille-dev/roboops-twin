import itertools

import rclpy
from rclpy.node import Node
from std_msgs.msg import String


class MissionStatusPublisher(Node):
    def __init__(self):
        super().__init__('mission_status_publisher')
        self.publisher = self.create_publisher(String, 'mission_status', 10)
        self.counter = itertools.count(1)
        self.timer = self.create_timer(1.0, self.publish_status)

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


if __name__ == '__main__':
    main()
