from setuptools import find_packages, setup

package_name = 'roboops_day1'

setup(
    name=package_name,
    version='0.0.0',
    packages=find_packages(exclude=['test']),
    data_files=[
        ('share/ament_index/resource_index/packages',
            ['resource/' + package_name]),
        ('share/' + package_name, ['package.xml']),
    ],
    install_requires=['setuptools'],
    zip_safe=True,
    maintainer='Lee',
    maintainer_email='lee@example.com',
    description='01 ROS 2 nodes for RoboOps mission status publishing and monitoring.',
    license='Apache-2.0',
    extras_require={
        'test': [
            'pytest',
        ],
    },
    entry_points={
        'console_scripts': [
            'mission_status_publisher = roboops_day1.mission_status_publisher:main',
            'mission_status_monitor = roboops_day1.mission_status_monitor:main',
        ],
    },
)
