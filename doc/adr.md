# Monitoring

## Context
Tracking performance, control, and analysis of the entire system and applications locally, in the cloud, or in containerized environments. The toolset must increase stability and reliability, improve performance, reduce or eliminate downtime, and enhance data security. It should enable planning for updates and new projects and better allocation of time and other resources. The goal is to detect and resolve issues before users notice them.

### Considered Options
- Blackfire + New Relic
- Prometheus + Grafana
- Zabbix
- Nagios

## Decision
Deployed Prometheus (using node_exporter for metric collection) + Grafana. Open-source.

The system is cost-effective, requires no additional expenditure, and is simple to install. Prometheus is a monitoring and alerting tool used in cloud environments, offering a scalable, flexible, and efficient solution for IT infrastructure monitoring. It allows for easy monitoring of extensive clusters and distributed systems. Its flexible architecture enables the collection of metrics from various sources, including applications, services, and system components. The time-series database ensures fast query response times and efficient data storage. Prometheus provides a powerful query language called PromQL, allowing for complex analysis, aggregation, and calculation of collected metrics. This helps in gaining valuable insights into system behavior and troubleshooting performance issues. Prometheus is constantly evolving and improving; it integrates easily with other cloud tools and frameworks, such as Kubernetes, enhancing their functionality and usability in modern application environments. Using the `blackbox_exporter`, Prometheus can monitor the status of http/https applications. It also integrates with the Alertmanager notification manager.

Grafana allows collecting data by individual metrics or targets and combining them on summary information panels — dashboards.

## Consequences
The system allows viewing and managing the performance quality of the entire system and applications, as well as data analysis and error tracking. The monitoring tool is a critical asset for continuous tracking and analysis of infrastructure operation based on metrics and long-term storage.

**Cons of Prometheus:**
- High RAM consumption.
- Lack of a built-in replication mechanism.
- System performance can be suboptimal in some cases.
- Security concerns (metrics can be easily accessed if not properly secured).

---

## Pros and Cons of Options

### Blackfire + New Relic
**Pros:**
- Automates scenarios and configures regression tests using custom metrics.
- Collects profiling data on time, I/O wait, memory, network calls, HTTP, and SQL requests.
- Integrates with many third-party services and applications.
- Supports a wide range of standard PHP libraries.
- Supports all major platforms (Linux, MacOS, Windows).
- Performance metrics can be captured in visual graphs.
- Flexible and straightforward configuration.
- Supports applications written in Ruby, Java, .NET, Python, PHP, Node.js.
- Scales easily.

**Cons:**
- Complex to configure.
- Not a "ready-to-use" solution — requires a CLI utility and Chrome extension for profiling.
- Additional code overhead: in PHP, performance measurement impacts performance. Understanding resource consumption requires writing additional code.
- Framework-dependent: not suitable for all environments.
- Cloud-only monitoring (though agents are installed on target servers).
- No multi-location backup provided.
- Uses proprietary protocols.
- Lacks OpenTracing support.
- Kubernetes support is still experimental.

### Zabbix
**Pros:**
- Free.
- Single point of access for all users.
- Minimum check interval is one second.
- Access to data and configuration is segregated.
- Supports all major platforms (Linux, MacOS, Windows).
- Can use MySQL, PostgreSQL, SQLite, or Oracle as a metrics database.
- Extensive monitoring capabilities.

**Cons:**
- Complex configuration (not beginner-friendly).
- Difficult and slow to scale.
- High hardware requirements.
- All monitoring data is stored in the database (requires additional computing power).
- Does not provide native high availability/fault tolerance.
- Monitoring is performed via an agent that runs constantly and must be installed on every server.

### Nagios
**Pros:**
- Free.
- Easy to set up.
- Simple file format that can be edited with utilities.
- Many third-party plugins available.
- Supports timestamped comments.

**Cons:**
- Cannot analyze performance.
- No built-in visualization (except for the network map).
- No interface-based configuration. Changes require editing a file and a full system restart (10-15 minutes).
- High process overhead (separate process for each plugin).
- Too large an interval between checks and parameter measurement.
