import rclpy
from rclpy.node import Node
from std_msgs.msg import String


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


def main(args=None):
    rclpy.init(args=args)
    node = MissionStatusMonitor()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == '__main__':
    main()
