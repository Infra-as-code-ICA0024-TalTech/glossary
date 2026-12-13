# ICA0024 Concept glossary

A study reference for Lectures 1-12. Terms explain the principles used in the questionnaires, without requiring product-specific syntax. Entries are grouped by the lecture that first explains them and ordered alphabetically within each group. A concept that returns in a later lecture is defined only once; a term in *italics* inside a definition refers to another entry.

## Lecture 1: Infrastructure as Code concepts

### Actual state

The observed condition of infrastructure at a particular time. It can differ from the desired state because of manual changes, failures, incomplete deployment, or changes outside the automation's control.

### Cattle versus pets

A metaphor for two ways of treating servers. Pets are unique, hand-maintained machines whose loss is a serious problem; cattle are interchangeable instances that are recreated from maintained definitions when they fail. Treating servers as cattle still requires their persistent data to be kept and recovered separately.

### Configuration drift

A difference between actual managed configuration and its intended baseline. A difference between environments is not automatically drift: explicitly approved differences, such as production capacity, can be intentional.

### Convergence

The process of bringing actual state into agreement with desired state. Some tools converge only when someone runs them, while others keep comparing and correcting continuously, so drift between runs is handled differently. An operation that does nothing repeatedly may be idempotent but still fail to converge if the starting state is incorrect.

### Declarative configuration

A description of the state that should exist, leaving automation to determine the necessary operations. Declaring a result does not eliminate dependencies or guarantee that every operation can run in parallel.

### Dependency

A relationship in which one resource or operation needs another resource or its output. For example, configuring a new server may require its assigned address. Expressing this relationship is more reliable than relying on file order or copied values.

### Desired state

The intended condition of the resources being managed, expressed in maintained definitions and configuration values. It is the reference against which actual state is compared; it may describe only part of a system.

### Idempotence

The property that repeating an operation after it has reached its result produces no further state changes under unchanged relevant conditions. Checking state is compatible with idempotence. An unchanged result alone does not prove that the state is correct.

### Immutable infrastructure

An approach in which deployed instances are replaced with newly prepared instances when changes are needed. Persistent application data must survive replacement through separately managed storage or a tested migration or recovery process.

### Imperative configuration

Instructions describing operations to perform and their order. Their effects can depend on the starting state. An imperative procedure can be designed to be idempotent; declarative and idempotent describe different properties.

### Infrastructure as Code (IaC)

Managing infrastructure through maintained, machine-readable definitions that can be versioned, reviewed, validated, and applied repeatedly. Keeping a file in version control does not by itself guarantee correct automation or reproducible external inputs.

### Infrastructure as a Service (IaaS)

A service model that provides infrastructure resources such as virtual machines, storage, and networking. Customers typically manage guest operating systems and application software; the precise responsibility boundary depends on the service.

### Infrastructure pillars

Compute, storage, and network. Compute executes workloads, storage retains data, and networking connects resources. These are infrastructure capabilities rather than names of tools or deployment environments.

### Mutable infrastructure

An approach in which changes are applied to existing running instances. It can support targeted updates, but the process must manage drift and account for the state already present on each instance.

### Platform as a Service (PaaS)

A service model that provides a managed platform for deploying applications. Compared with IaaS, more operating-system and runtime maintenance typically moves to the provider, while the application team retains responsibility for its application and requirements.

### Source of truth

The authoritative maintained definition or record for a particular kind of information. Dependent configuration should obtain that information through a clear relationship rather than through independently edited copies. Authority does not remove the need to inspect actual state.

### Version control

Recording changes to definitions over time so they can be reviewed, compared, and traced. Restoring an earlier source revision can support recovery planning, but it does not automatically restore deleted data or reverse infrastructure changes safely.

## Lecture 2: Images and machine initialization

### Base image

The image from which a machine or another image is created. Moving stable, rarely changing state into a shared base reduces later provisioning work, while derived images add workload-specific software. Updating the base does not automatically update derived images or running instances.

### Boot-time initialization

Configuration performed when an instance starts for the first time, often from instructions supplied to the platform when the instance is created, sometimes called user data. It typically provides identity or environment-specific values. A first-start action is not a continuous configuration check, and its output is often harder to inspect than a separate configuration run.

### Build-time configuration

Software installation and configuration performed while preparing an image. The result becomes part of a reusable artifact. Common, relatively stable requirements are often prepared here to reduce repeated work when instances start.

### Container

An isolated execution environment for application processes. Typical Linux containers share a host Linux kernel, unlike virtual machines with their own guest kernels. This affects compatibility and the isolation boundary; sharing a kernel does not mean having no isolation.

### Custom image

An image prepared with selected organizational or workload-specific software and configuration. It can provide a tested common starting state and reduce launch-time setup. Its usefulness depends on maintaining and validating its build process.

### Golden image

A master image from which all machines of a given kind are started. If it is prepared by hand and captured as a snapshot, it collects undocumented changes and cannot be rebuilt reliably; if it is built automatically from maintained definitions, the same idea is sound. The name alone does not tell which of the two practices is used.

### Hypervisor

Software that provides and manages virtualized hardware on which virtual machines run. A hypervisor can run directly on physical hardware or within a host operating system, depending on its design.

### Image compatibility

Whether an image is suitable for a target platform, image format, and processor architecture. Equivalent intended software baselines may need different image artifacts for different targets; one image is not automatically portable everywhere.

### Image hierarchy

An organization of image definitions into shared bases and specialized descendants. It reduces duplicated baseline logic, but changes still require rebuilding and testing affected descendants and deliberately updating deployed instances.

### Machine image

A reusable artifact containing a starting operating-system and software state for a machine. Multiple instances can start from the same image and later diverge. Instance changes do not automatically modify the source image.

### Persistent data

Application information that must outlive a process or replaceable instance, such as user records. Image replacement must account for this data separately; recreating software is not the same as recovering application data.

### Rebuildability

The ability to recreate a system or artifact through a maintained, understood process rather than relying on undocumented manual changes. Rebuildability does not necessarily imply byte-for-byte identical output if the process uses changing external inputs.

### Reproducibility

The ability to obtain the same specified result from controlled inputs and a defined process. For matching software versions, the base image and dependencies must be controlled as well as the instructions. Exact binary reproducibility may require additional controls.

### Snapshot

A point-in-time capture of state, subject to the scope and consistency of the snapshot mechanism. It can support restoration or cloning, but does not explain how that state was constructed or replace maintained build definitions.

### Stock image

A supplied starting image, often provided by an operating-system or platform vendor. It can be used directly or customized. Its suitability and version still need to be selected and checked for the intended workload.

### Virtual machine (VM)

A machine-like environment with virtualized hardware and a guest operating system, including its own kernel. It consumes resources from an underlying host and can have a lifecycle independent of other virtual machines on that host.

## Lecture 3: Server state and configuration organization

### Agentless and agent-based management

Two ways for a configuration tool to reach managed machines. Agent-based tools run a helper process on every node, while agentless tools connect over existing remote-access protocols and push changes during a run. Agentless management is simpler to adopt, but the targets must still be reachable, accept the credentials, and provide what the tool needs to run there.

### Change detection

Determining whether relevant observed or generated configuration differs from the intended result. Meaningful checks can trigger necessary updates or reloads. The presence of a directory alone does not establish that the intended software version is installed.

### Composition

Combining smaller configuration units into a complete deployment definition. The composition should make selected units, their inputs, and their relationships understandable; breaking a system into files does not automatically produce clear boundaries.

### Configuration baseline

An agreed starting set of settings and software requirements for a class of systems. A shared baseline can be combined with workload-specific requirements and approved environment differences. It must be maintained and checked against actual systems.

### Configuration override

A value that intentionally replaces a default or a value from another configuration layer. Clear, documented precedence rules are needed to explain which value takes effect and to prevent hidden conflicts.

### Configuration parameter

An explicit input that varies the behavior of a reusable definition, such as capacity or an environment-specific endpoint. Parameters allow shared logic to remain common while keeping intended differences visible and reviewable.

### Configuration template

A file with placeholders that are filled from variables and gathered facts before it is written to a target. It keeps one shared structure while letting values differ per host or group. Every placeholder needs a defined value in the run's context; a missing value should stop the run rather than produce an incomplete file.

### Day 1 and day 2 operations

Day 1 is the initial installation and configuration of a system; day 2 covers later maintenance such as updates, restarts, and cleanup. Initial setup can be mostly declarative, but maintenance often needs some imperative compensating actions, such as a restart after a configuration change. Treating day 2 as a repeat of day 1 can miss these follow-up steps.

### Default value

A value used when no higher-priority value is supplied under the configuration scheme's rules. Useful defaults simplify reuse, but they should not conceal required choices or make the effective configuration hard to understand.

### Environment-specific configuration

Values and deliberate variations associated with an environment such as development or production. Keeping these separate from shared logic makes differences easier to review without independently maintaining complete copies of the same definitions.

### Functional verification

Checking that the system performs an intended behavior, such as serving a user request or accessing its database. Successful configuration operations do not by themselves establish that the full application works.

### Host group

A named selection of machines sharing a relevant purpose or property, such as web servers or all machines in one environment. Groups help apply common configuration broadly and specialized configuration only to the appropriate targets.

### Inventory

A maintained representation of managed hosts, groups, and relevant targeting information. It supports selecting and reaching configuration targets. It may be supplied statically or derived from current infrastructure information and is not a complete snapshot of server state.

### Partial state management

Managing only the resources or properties explicitly included in the automation's scope. Unmentioned resources may remain unmanaged; their omission is not automatically a request to remove them or proof that they meet a complete baseline.

### Reusable configuration unit

A coherent package of configuration responsibilities and supporting resources, sometimes called a role or module. Clear inputs and boundaries support reuse and focused maintenance. Units can still depend on one another and need integration checks.

### Separation of concerns

Organizing definitions around distinct responsibilities, for example keeping the list of managed machines, the configuration data for groups and hosts, and the configuration code apart so that each can change independently. This can improve ownership and review without requiring separate products or repositories for every concern.

### Service reload and restart

A reload asks a service to reread configuration where that behavior is supported; a restart stops and starts the service. The appropriate action depends on the service and change. Running either action unconditionally can introduce unnecessary work or disruption.

## Lecture 4: Resilience and verifying configuration code

### Automated safeguard

An automated check placed around configuration code, such as a test, linter, or policy, that must pass before a change moves on; also called a guardrail. Because configuration is code, it can be checked by code, including code produced by an AI assistant. A safeguard reduces risk only as far as its checks reflect the behavior that actually matters.

### Availability zone

A physically separate data-centre location within a cloud region, which is a geographic area made up of several such zones. Spreading instances across zones lets a service survive the loss of one zone. Placing everything in one zone, or depending on a single shared component, still leaves a single point of failure.

### Chaos engineering

Deliberately and repeatedly introducing failures, such as stopping random servers, disabling a whole zone, or simulating traffic spikes, to show that a system recovers without users noticing. It turns resilience from an assumption into something that is tested regularly. It is only safe when recovery is automated and the impact of each experiment is understood.

### Clean-state testing

Running configuration code both against a freshly prepared machine and against one that has already been configured. Repeated runs on one long-lived machine can hide steps that only work because of earlier manual or partial changes. A cleanup procedure can make this faster, but a full rebuild remains the final check.

### Conflicting resource ownership

A situation in which two definitions manage the same resource with different intended values, such as one directory with two different owners. Each run then changes the resource back and forth, so the code never reaches a stable result and appears not to be idempotent. Every managed property should have one clear owner.

### Fast feedback loop

Keeping the time between making a change and seeing its tested result short, for example with quick resets and targeted runs. Problems are then found while the change is still fresh. Speed does not replace the slower, complete checks needed before a release.

### Linter

A static analysis tool that checks code against rules for style, structure, maintainability, and risky constructs, beyond basic syntax. Its findings often point to code smells: signs that code is fragile or hard to maintain even though it runs. A clean linter result does not show that the configuration produces a working system.

### Recovery test

Deliberately stopping, restarting, or deleting a server or environment to check that it comes back in a working state. Once recovery is proven, monitoring can restart or replace failed machines automatically. A configuration that works only until the next reboot has not passed a recovery test.

### Scream test

Stopping a resource that seems unused and waiting to see whether anyone or anything reports a problem. It also checks whether monitoring and alerting react to an outage. Silence is weak evidence, so the resource should remain recoverable in case a rarely used dependency appears later.

### Secrets outside version control

Keeping private keys, passwords, and tokens out of committed code, for example by excluding them with an ignore file and supplying them from a protected store when needed. Deleting a committed secret in a later change does not remove it from the repository history; the history can be rewritten and force-pushed, but copies may already exist, so an exposed secret must be replaced. Committed secrets are usually the first issue a security review flags.

### State-aware operation

An operation that inspects the actual state of a resource and changes only what differs, such as a package or service management step. A generic command guarded only by a check for an existing file is weaker, because the file can exist while the resource is still wrong. Generic commands remain a fallback when no state-aware operation exists.

### Zero-downtime deployment

Applying changes during normal operation without users noticing, for example by preparing a new version alongside the old one and switching traffic once it is healthy (blue-green deployment). It reduces reliance on announced maintenance windows. It requires redundancy, health checks, and changes that old and new versions can tolerate at the same time.

## Lecture 5: Declarative cloud provisioning and state

### API-driven infrastructure

Infrastructure whose resources are exposed as objects that programs create, read, update, and delete through an API. These calls are imperative: a script must know which calls to make and in which order. Declarative tools use the same API but work out the calls from the described result.

### Data source

A lookup that reads information about existing resources managed elsewhere, such as a network, its subnets, or the latest suitable image, without creating anything. It avoids copying identifiers into code by hand. Its result can change between runs, for example when a newer image is published.

### Execution plan

A preview of what a run would add, change, or destroy, produced by comparing the code, the recorded state, and the real infrastructure. Some changes cannot be made in place, so the plan shows the resource being destroyed and recreated. A plan should be read before it is applied, and it describes intended operations rather than guaranteeing that they will succeed.

### Health check

A periodic probe that a load balancer or platform uses to decide whether a node can receive traffic. A node that fails several consecutive checks is taken out of rotation until it recovers. A health check proves only what it tests, so a shallow check can pass while the application is still broken.

### Load balancer

A single, stable entry point that spreads traffic across several nodes, absorbs spikes, and lets nodes be replaced without clients noticing. In a cloud it is usually assembled from several related resources, such as listeners, target groups, and network rules. It is a resource with its own cost and failure modes, not just a setting.

### Managed service

A provider-operated service, such as a managed database, that takes care of tasks like clustering, backups, and upgrades. It trades money and some control for less operational work than installing the same software on virtual machines. The consumer still configures it, secures access to it, and remains responsible for its data.

### Provider

A plug-in that connects a declarative provisioning tool to one API, such as a cloud, DNS, or monitoring service, and exposes that API's objects as resources. Several providers can be combined in one project. A provider reflects the platform's own resource model, so much of the complexity comes from the platform rather than from the tool.

### Provisioner

An imperative step, such as running commands or copying files, attached to a declaratively managed resource. It typically runs only when the resource is created, so later changes to the step are not applied to existing resources. Preparing an image or using a configuration tool is usually more predictable than mixing the two approaches.

### Remote state

Recorded state kept in shared storage outside an individual workstation, so that a team works from the same record. Only one run should change it at a time, which is usually enforced with locking. It must be protected like the infrastructure itself, because state can contain sensitive values.

### Resource definition

The basic unit of declarative provisioning code: a resource type from a provider, a local name used for references, and attributes describing the desired object. It plays a role similar to a single task in server configuration. The local name identifies the definition in code and is not necessarily the resource's name on the platform.

### State file

A tool's record of the objects it created and their identifiers, used together with the code and the real infrastructure to decide what to change. Because of it, a resource removed from the code is destroyed, whereas tools without recorded state need an explicit cleanup step. Recorded state can still differ from reality and can contain secrets, so it does not replace inspecting actual state.

### State splitting

Dividing infrastructure into several projects, each with its own state, for example by layer or by how often its parts change. Smaller states let teams work without blocking each other and limit the effect of a mistake. Values needed across the split must then be shared through explicit outputs or lookups rather than direct references.

## Lecture 6: Choosing cloud deployment options

### Conditional resource

A resource that is created only when an input enables it, for example an optional load balancer that is switched off by default. Inputs can then control the shape and cost of an environment without separate copies of the code. Each combination of options is a different configuration that needs to be tested.

### Container image

The packaged application with its dependencies, from which containers are started. The same image can be run by functions, container services, virtual machines, or clusters, which keeps deployment options open. The term is wider than any one container engine, and the image still needs permissions, configuration, and a runtime environment around it.

### Container registry

A service that stores and distributes container images; it can be public, self-hosted, or provided by the cloud. Private application images belong in a private registry, which can be defined as code together with rules such as how many images to retain. A registry used by several deployments is shared infrastructure and may deserve its own project and state (see *State splitting*).

### Containers as a service (CaaS)

A compute option in which the provider runs container images as tasks or services without exposing the underlying machines. A task definition describes how to run a container, while a service keeps the intended number of copies running. An always-running container is paid for even when it receives no requests.

### Event-driven architecture

An application design made of small handlers that react to events such as requests, messages, or schedules. It fits functions well because each reaction can run independently. A monolithic application usually fits better in one long-running container, virtual machine, or cluster.

### Function as a service (FaaS)

A compute option in which the platform runs code, packaged as an archive or container image for a supported runtime, in response to events such as HTTP requests or schedules. The platform starts more function instances as concurrent requests grow and removes them when traffic stops. Execution-time and runtime limits make it unsuitable for some long-running work.

### Managed container cluster

A container orchestration cluster, such as managed Kubernetes, whose control plane is operated by the provider. It can handle far larger and more complex workloads than a few containers need. It still includes virtual machines and usually a load balancer, so it costs more and brings more operational responsibility.

### Scheduled event

An event emitted on a schedule by a separate platform service to start a function or container task. Moving scheduling out of the application means compute runs, and is paid for, only when the job runs. The scheduler needs its own permission to start its target.

### Secrets management service

A platform service that stores secrets, such as passwords or keys, which applications read by name at run time instead of having them in code or images. The application needs explicit permission to read each secret. Values passed through provisioning code can still end up in recorded state unless the tool supports values that are not stored.

### Serverless

Compute options in which the platform hides the machines, so users deal with code, permissions, and integrations rather than servers. Functions and containers as a service are both examples. Servers still exist, and their limits, costs, and failure modes still affect the design.

### Usage-based pricing

Paying for resources while they run or handle work, such as function execution time, rather than for capacity that is always on. Idle usage-based resources can cost little or nothing, while always-on resources such as load balancers or running machines cost money even without traffic. A small change in code can therefore produce a large change in cost.

### Workload permissions

Access rights granted to applications and services rather than to people, ideally narrowed to exactly what they need, such as one secret or one image repository. When resources are created through code, nothing is granted by default, not even writing logs, whereas an interactive console may add such permissions silently. Missing permissions are a common reason why code that imitates a console setup fails.

## Lecture 7: Modules, versioning and automated quality checks

### CI/CD pipeline

An automated sequence that runs on every change: fast checks such as linters, policy checks, and smoke tests first, then delivery to a first environment such as staging with integration and monitoring checks, and only then production. Ordering stages from cheap to expensive gives early feedback. A pipeline enforces only the checks it actually contains.

### Insourcing

Copying the code of an existing, often inactive, third-party module into your own codebase, adapting it, and maintaining it yourself. It preserves useful work when the original project no longer meets your needs. From then on, fixes and security updates are your own responsibility.

### Integration test

A test that applies infrastructure code to real or realistic targets, such as containers or virtual machines with different operating systems, and checks the result. It catches what usually breaks in practice, such as package names that differ between distributions. It needs test images, machines or runners, and a way to create and destroy throwaway targets.

### Module interface

The set of inputs and defaults through which consumers configure a *reusable configuration unit*. It is the contract that versioning protects, so changing it can break consumers. A module with hundreds of inputs often indicates the wrong abstraction; several focused modules are usually easier to use.

### Module quality assessment

Judging a third-party module before adopting it: how active it is, how quickly issues and security problems are fixed, how its interface has evolved, who maintains it, and whether it has documentation, examples, and tests. Popularity and download counts show the scale of use, not suitability. An adopted module becomes part of your own infrastructure's risk.

### Module registry

A shared library where reusable modules or roles are published, discovered, and downloaded. It makes existing work easy to find and reuse. Publication in a registry does not guarantee quality, so each module still needs a *module quality assessment*.

### Policy as code

Organization-wide rules, such as required tags, approved providers, or size and security limits, written as code and checked automatically by a policy engine. A violation can produce a warning or stop the pipeline before the change reaches infrastructure. Policies check rules about the code, not whether the deployed system works.

### Refactoring

Restructuring code to improve its boundaries and clarity, for example by extracting repeated logic into modules, without changing its intended result. Code that keeps growing without restructuring becomes hard for people and AI assistants to change safely. Refactoring relies on tests that show the behavior is preserved.

### Semantic versioning

A versioning scheme of major.minor.patch numbers. A patch release must not change the interface, a minor release may add backward-compatible functionality, and only a major release may introduce breaking changes. The scheme is a promise kept by people and checks; the numbers alone do not prove compatibility.

### Test matrix

Running the same tests against several target environments or parameter sets, such as different operating-system distributions, with one run per combination. It shows where behavior differs between targets. Each added dimension multiplies the cost, so the matrix should cover the targets that matter to the module's users.

### Unit test

A fast, local test of logic in isolation from real resources. For infrastructure code it often adds little, because much of the logic is already validated by the tool and real failures appear on real targets. It is not a substitute for an *integration test*.

### Version pinning

Referring to an exact module version rather than the latest release or a version range. Pinning lets maintainers release freely while each consumer decides when to upgrade. Pinned versions still need deliberate, tested upgrades, or consumers fall behind on fixes.

## Lecture 8: Module versioning and interface design

### Artifact repository

A place where released versions, such as modules, images, or application packages, are stored and distributed, for example as version-control tags, release pages, or files on a server. It isolates consumers from ongoing development because they use only published versions. The repository is itself infrastructure that must be maintained and protected.

### Environment

An isolated context that delivers an application's resources and dependencies, such as development, staging, or production. There is no universal definition: its scope depends on the organization, team, and scale. Creating every environment from the same module with different parameters reduces drift and keeps lower environments useful for testing (see *Environment-specific configuration*).

### Extension point

An input designed to let consumers add behavior without changing a module, such as a list of virtual hosts passed to a web-server role. It applies the *open-closed principle*. Each extension point becomes part of the interface and must be maintained.

### External module

A module, role, or package published by a community or vendor and imported rather than written in-house. A well-maintained one saves code, effort, and testing, and a large interface can be justified by wide use and sensible defaults. It still needs a *module quality assessment* and *version pinning*.

### Immutable release

A published version that is never changed after release; further work goes into new versions. Consumers can then rely on a version meaning the same code every time. Moving or reusing a version label breaks that guarantee.

### Internal module

A module written within an organization to encode its own conventions, such as sizing, tagging, security, and network layout. It is most useful for concepts specific to the organization, after checking what existing providers and modules already offer. Its authors know its consumers, so it usually needs fewer inputs than a public module, but it still needs tests and a release process.

### Module contract

The promises a module makes through its interface: every input is a commitment that its author must keep working in later versions. Supporting very different cases, such as two database engines in one module, creates a different contract that usually belongs in a separate module. A smaller contract is easier to test and to keep stable.

### Module producer and consumer

The producer is the team that develops, tests, and releases a module; consumers are the teams or projects that use it. Consumers choose which version to use and when to upgrade, and their needs should shape the interface. A producer that also uses its own module notices problems earlier, but that does not replace considering how others use it.

### Open-closed principle

A design rule stating that a module should be open for extension, through its inputs, but closed for modification, so consumers rarely need to change its code. It is applied with the knowledge available when the module is designed. Later needs may still require refactoring and a new version.

### Over-parameterization

Adding inputs for things that never differ between consumers, or wrapping a single resource in a module that exposes almost all of its settings. It adds complexity and testing effort without adding value. A useful first rule is to parameterize what affects security, size, and naming and to fix the rest.

### Release process

The automated steps a module goes through before publication: integration tests on test infrastructure, static and policy analysis, a publish step, and often a notification to consumers. In version control, tagging a commit can define the version number that consumers reference. Without such a process, a version number says nothing about which checks the code passed.

### Vulnerability patching

Keeping software patching separate from module design by exposing package or image versions as inputs. A security fix then becomes a change of value rather than a change of module code. A new module release is still needed when the fix changes the module's structure.

## Lecture 9: GitOps, pipelines and team workflows

### Continuous delivery

A practice of delivering changes frequently and reliably through automation, small batches, and built-in quality checks. It began in software development but depends on suitable infrastructure and on development and operations working together. Automating one step does not achieve it if changes still wait in queues between teams.

### Desired state controller

A component inside or near the infrastructure that repeatedly checks that the real state still matches the definitions in version control and corrects differences (see *Convergence*). It is sometimes treated as the fourth GitOps principle and is common on container platforms. It is optional: scheduled pipeline runs can provide much of the same checking.

### Everything as code

Applying the same version-control and pipeline workflow to anything that can be described as text, such as documentation, dashboards, alerts, service-level objectives, and security policies. It brings review, history, and automated checks to those artifacts. Each kind of artifact still needs suitable validation.

### Flow of change

How a change moves from the team that needs it to production. Separate team silos, tickets, and repeated questions can make a five-minute change take days. Improving the flow means removing waiting and handovers, not only automating the technical step.

### GitOps

Managing infrastructure and configuration through *declarative configuration* kept under *version control* in Git, with automated pipelines that verify and deliver every change. It is continuous delivery applied to infrastructure code and is not limited to container platforms. Keeping code in Git is not GitOps if changes are still applied by hand.

### Pipeline as code

A pipeline definition stored as code in the same repository as the infrastructure it delivers, and owned by that repository's team. It is reviewed and versioned like the rest of the code. Its checks act as guardrails that codify the owning team's rules (see *Automated safeguard*).

### Pull request

A proposed change on a separate branch, submitted for review to a repository, including one owned by another team. Pipelines check it without deploying it, people discuss it, and the owners merge it, which triggers delivery. It replaces ticket-based requests but still depends on timely review.

### Pull-based delivery

A delivery model in which an agent inside or near the infrastructure periodically fetches definitions from version control and applies them. The pipeline service then needs no direct access to the target. The agent holds broad permissions close to the infrastructure and must itself be secured and monitored.

### Push-based delivery

A delivery model in which a pipeline service runs provisioning or configuration tools and pushes changes into the target. Each change is a visible pipeline run, which makes it easy to follow. The pipeline environment needs network access and credentials for the infrastructure, which is a security concern, especially for externally hosted services.

### Release and deployment separation

Keeping the publication of a tested application version apart from the decision about where it runs. Application pipelines publish artifacts to an *artifact repository*, while the infrastructure repository records which version runs in each environment. Version updates can be committed automatically, so that repository has both human and automated authors.

### Repository ownership

The arrangement in which the team that owns a repository defines its structure, pipelines, and rules, such as linter settings, and only that team merges to the main branch. Other teams contribute through pull requests. Consistency within the team matters more than any particular style rule.

### Self-service interface

A simple, documented way for other teams to make frequent changes themselves, such as editing structured data files in a repository or using a self-service portal. The internals can remain as complex as the owning team needs. Without automated checks behind it, self-service only moves risk to another team.

## Lecture 10: GitOps delivery and Kubernetes as a control plane

### Cluster API server

The HTTP API of a container cluster's *control plane*, through which every client, such as a command-line tool, a GitOps agent, or a controller, reads and changes objects. It validates each submitted object, runs admission checks, and stores valid objects as the *desired state* in the cluster's database. It does not start anything itself: the *workload scheduler*, the controllers, and the *node agent* watch the stored objects and do the work (see *Object controller*).

### Container group

The smallest unit that a container cluster runs, called a pod in Kubernetes: one or more containers that are scheduled and started together. On such a cluster an application can run only as containers inside these groups, so it must first be packaged as a *container image*. A group is one object type in the cluster API and is usually created by a higher-level object rather than directly.

### Control plane

The management layer of a platform that accepts requests through an API, validates them, stores the *desired state* together with the reported *actual state*, and drives the machines that do the work. Cloud providers run internal control planes for their own services; a container cluster exposes its control plane and lets it be extended. Clients never configure the worker machines directly, which adds a layer that direct server configuration does not have.

### Control plane as a database

A way of understanding a container cluster: API operations such as create, apply, get, and delete resemble SQL statements, admission hooks that block or change incoming objects resemble triggers, object types resemble tables, and controllers are the applications that connect the stored records to the outside world (see *Object controller*). The model explains why one API can manage very different resources. As in a database, storing a record only records an intention; a controller must still do the work.

### Manifest

A declarative description of one object for a container cluster, such as a deployment, a service, a volume claim, or a set of settings, usually written in YAML and kept in version control. It is sent to the cluster API, where it becomes part of the *desired state*. One manifest can lead to several objects, because controllers create the objects that it implies (see *Object controller*).

### Manifest package

A versioned bundle of manifests with configurable values, often called a chart, that deploys an application or component into a container cluster as one unit. It plays a role similar to a module or a *reusable configuration unit* for other tools. A GitOps agent can deploy a package from a repository or a package registry; like a module, the package hides its contents, so its templates and defaults still need to be understood.

### Node agent

The agent that runs on every worker machine of a container cluster and controls it: it asks the container engine to start the containers of each *container group* assigned to the machine and reports their status back to the *control plane*. Its reports provide the cluster's *actual state*, such as running, stopped, or failing to start. Because every worker is built from the same image with the same agent, workers need little individual configuration.

### Object controller

Logic in the *control plane* that fulfils the contract and life cycle of one object type by creating, changing, or deleting other objects or external resources. Built-in controllers turn a deployment into a replica set and the replica set into container groups, so one *manifest* produces a graph of objects. Teams can write controllers for their own object types; unlike a *desired state controller*, an object controller works from objects already stored in the cluster rather than from Git.

### Operator

A plug-in installed into a container cluster that adds custom object types, such as certificates, database clusters, backups, or message-queue topics, together with the controllers that manage them. It packages operational knowledge behind a declarative interface, much like a module or a *reusable configuration unit*. Operators are written by people, so they need the same *module quality assessment* as any *external module*, and their users still need to understand what is being managed.

### Pull request automation

A service that watches pull requests, plans the proposed infrastructure change, and applies it when someone asks in a pull request comment, posting every plan and its output to the pull request. It locks a project while a plan is pending, so that two requests do not change the same infrastructure at once. The cloud credentials live only on that service, which turns *push-based delivery* into a form of *pull-based delivery*; changes pushed straight to a branch, without a *pull request*, bypass it.

### Role-based access control (RBAC)

Permissions granted to roles and assigned to users or services, defining which actions they may perform on which objects. In a cluster's *control plane* they can be scoped to namespaces, which are named groups of objects, so that a team may, for example, create storage buckets only in its own namespace; admission checks can add rules such as naming or region. Enforcing such rules in the control plane applies them to every client, instead of repeating them in each pipeline.

### Universal control plane

The view that the extensible *control plane* of a container cluster can become a single interface for any infrastructure abstraction, from containers to cloud resources such as storage buckets or managed databases: a platform for platforms. Provider controllers call the cloud APIs, so creating or deleting an object creates or deletes the resource. It can replace some provisioning code in large organizations, but it adds a complex platform that someone must configure and understand.

### Workload scheduler

The *control plane* component that decides which worker machine runs each new *container group*. By default it prefers the least loaded machine, and its rules can be customized. It only places the workload; the *node agent* on the chosen machine starts its containers.

## Lecture 11: Monitoring as code and service level objectives

### Alert fatigue

The state in which a team receives so many alerts, many of them false alarms about single components, that it starts to ignore them and misses the one signal that the system is degrading. Alerting on the disk, CPU, and memory of every server is a common cause, for example when a disk fills up during a normal weekly batch job. Fewer alerts on symptoms that users feel, such as a fast *burn rate*, help more than lower thresholds or more per-server rules.

### Burn rate

How fast a service spends its *error budget*, expressed as the observed error rate divided by the error rate that its objective allows. A burn rate of 1 uses up exactly the whole budget by the end of the objective's period; with a 30-day period, a burn rate of 14.4 spends 2% of the budget in one hour and all of it in about two days. Alerting on the burn rate rather than on a fixed error rate ties every alert to the objective (see *Multi-window burn-rate alert*).

### Critical path monitoring

Dashboards and alerts that show whether the system does what its users need, following everything a request depends on, such as the database connection, at the level of the whole system rather than of individual servers. If customers report an outage before any dashboard turns red, the monitoring has missed the critical path. Per-server metrics remain useful for finding the cause once a symptom is visible.

### Dashboard as code

A dashboard kept in version control as its JSON definition, or generated from a general-purpose language whose functions build the same panels and queries for several services or repositories; an application of *everything as code*. It is often designed in the dashboard tool first and then exported, and it is delivered with the application, because only people who know the business logic can define business metrics such as orders or revenue. Changes made only in the tool are lost on the next deployment.

### Error budget

The share of requests or time that may fail within the period of a *service level objective (SLO)*: an objective of 99.5% good requests over 30 days leaves 0.5% of them, roughly 3.6 hours of full outage. Errors will happen, so the team may spend the budget on releases and experiments while it lasts; once it is spent, feature work stops and the team focuses on reliability. The budget is judged over the whole period, not reset every day.

### Metrics exposure

Making an application or component publish measurements about itself, usually through a library of its framework on an extra HTTP endpoint, from which a metrics server or collector gathers them. Open standards such as OpenTelemetry define how metrics, logs, and traces are exposed and collected. Nothing can be monitored without it, and choosing which metrics to expose is the developer's responsibility.

### Metrics query language

A query language for a *time-series database*, comparable to SQL for metrics; PromQL is a widely used example. Many raw metrics are counters that only grow, such as total CPU seconds or total requests, so queries turn them into per-second rates, filter series by their labels, and aggregate them, for example as busy CPU time per node. Dashboards and alerts are built from such queries, and a query can only use metrics that something exposes (see *Metrics exposure*).

### Multi-window burn-rate alert

An alert on the *burn rate* that fires only when both a long and a short window exceed the same threshold. For a 30-day objective the usual values page someone at a burn rate of 14.4 over one hour (with a five-minute short window) or 6 over six hours (30 minutes), and open a ticket at 3 over one day (two hours) or 1 over three days (six hours). The long window confirms that a real share of the budget is gone, and the short window lets the alert stop soon after the problem is fixed.

### Push gateway

A component that accepts metrics pushed by short-lived batch or scheduled jobs, which may finish before a metrics server collects them from an endpoint. The server collects the metrics from the gateway instead, so they end up in the same store as all others. It reverses the usual flow only for such jobs; long-running services should rely on their own *metrics exposure*.

### RED method

A way of monitoring a request-driven service through three metrics: the rate of requests, the errors among them, and their duration. It shows how users experience the service: how busy it is, how many requests fail, and how long users wait. What counts as an error depends on the view; for a web service usually only server errors (5xx) count, because invalid client requests are not failures of the service.

### Service level agreement (SLA)

A contract with a customer about the reliability of a service, with consequences such as a refund if it is missed. Each additional nine of availability needs more automation, redundancy, and self-healing: 99.999% allows only about five minutes of downtime a year and is rarely worth its cost, while two or three nines are reasonable for most systems. The internal *service level objective (SLO)* is set stricter than the agreement, so that the team can react before the contract is broken.

### Service level indicator (SLI)

A measurement of how well a service works for its users, usually good events divided by all events, such as the share of requests answered without a server error or within 300 ms. It is derived from metrics that the service already exposes, such as those of the *RED method*. Different components and user journeys can have different indicators.

### Service level objective (SLO)

A target for a *service level indicator (SLI)* over a long period, such as 99.5% good requests over 30 days. It is an internal goal rather than a contract, so missing it is not a breach but a signal to switch to reliability work (see *Error budget*). Like dashboards, an objective can be kept as code: tools generate the matching recording rules, which precompute the indicator, and the alert rules from a short specification.

### Time-series database

A store optimized for metrics: each data point is a metric name, a value, a timestamp, and labels that describe its source, such as the host or route. A data point records what was measured at one moment and is never overwritten, so the store is optimized for writing once and reading many times, usually in aggregated form, for example as a per-second rate or a sum per node. Prometheus is a widely used example, especially with container clusters.

### USE method

A way of examining each resource, such as CPU, memory, a worker pool, or a database connection pool, through its utilization, saturation, and errors: how busy it is, how much work waits because it is full, and which errors it shows. A full connection pool, for example, makes requests wait even while the CPU is idle. The *RED method* shows that users suffer; the USE method helps find which resource is the cause, and together they cover the four golden signals of latency, traffic, errors, and saturation.

## Lecture 12: Policy and security as code

### Admission policy

A *runtime policy* that a container cluster's *control plane* evaluates when an object is created or changed, before it is stored, so that it can reject the object, report it, or add missing settings. Policy engines such as Kyverno or OPA Gatekeeper add these checks, for example forbidding containers that run as root. Unlike checks in one repository's pipeline, an admission policy applies to every client of the cluster, including changes made by hand.

### Built-in and custom checks

Policy tools often ship a large library of built-in checks for many code formats and well-known mistakes, which makes them close to a *linter* but focused on security and misconfiguration. Custom checks encode what no general library knows, such as the team's conventions, cost limits like approved instance sizes, and lessons from past incidents, so that people and AI assistants do not repeat the same mistake; they can combine several attributes or define exceptions. Built-in checks that do not fit the context, for example one that would force paying for cross-region replication, are skipped deliberately in the tool's configuration.

### Deny rule

A policy rule that describes a forbidden pattern in the input and returns a message about it, for example "containers must not run as root" for a deployment that does not prevent it. Any returned message fails the check, while a warning rule reports a problem without failing. A useful message names the resource and says how to fix it.

### Encrypted secrets in version control

Keeping secrets in the repository only in encrypted form, so that changes to them are versioned and reviewed like other code while only people or systems with access to the key can decrypt them. Tools such as SOPS encrypt the values with keys held in a key management service or a vault. It is a simple option for small projects; access to the key becomes the real protection, and a *secrets management service* is the usual alternative for larger setups.

### Least privilege

Granting an identity only the specific actions on the specific resources that it needs, and nothing else. A permission that allows every action on a resource means that a leaked token can do anything with it, including deleting it, so a policy can reject wildcard actions in access policies. It applies to people as well as to *workload permissions*, and narrow permissions take more care to define and maintain.

### Mutable image tag

An image tag such as "latest", or no tag at all, whose content can change after the deployment is written. A cluster can then pull a different image without any change in code: an untested build from another environment, or a malicious one pushed to a compromised *container registry*. Policies therefore flag such tags and require a fixed version or content digest, in the same spirit as *version pinning*.

### Network policy

A declarative firewall between applications in a container cluster, defined as an object in a *manifest* next to the application's other objects and enforced by the cluster's network layer. It shows that some policies are part of the infrastructure code itself, like a cloud security group or a storage bucket's access policy in provisioning code. Such policies take effect at run time, while *static analysis* can check that they were written as intended.

### Plan-time policy check

Running policy rules against the *execution plan* exported as structured data, such as JSON, rather than against the source files. The plan contains what reading the code alone cannot show: the values of variables, defaults merged in from elsewhere, and the region the provider will use. It needs a plan, so it runs in the pipeline before apply, and like any static check it does not see changes made outside the code.

### Policy engine

A tool that evaluates rules written in a policy language against structured input, such as an execution plan, recorded state, or cluster manifests, and reports the rules that fail. Open Policy Agent with its Rego language is a widely used example, and tools such as conftest run its rules against files. Because the rules describe a data model rather than one tool, the same language can check code statically in a pipeline and enforce rules at run time in a cluster or cloud (see *Admission policy*).

### Policy package

A versioned set of policy rules that is distributed and reused across many repositories, in the same way as modules or roles are for infrastructure code. A security or compliance team can make a package mandatory, so that commit hooks and pipelines across the organization give the same feedback for the same mistake. The benefit grows with the number of projects: for one small project a shared package can be overkill, while for hundreds it may be the only practical way to know where compliance stands.

### Policy test

A *unit test* for a policy, often written in the same policy language, that feeds the rule a deliberately bad input that it must reject and a good input that it must accept. Policies are code and can be wrong: a rule that never fires gives false confidence, and one that fires on everything blocks every change. Unlike much infrastructure code, policy logic is easy to test in isolation, and the tests matter most before a rule is shared with many repositories (see *Policy package*).

### Pre-commit hook

A script that Git runs before a commit is recorded, which can format code, run policy tests, and block a commit that contains a secret. It gives the fastest feedback and keeps a secret out of the history altogether, but it is installed on each developer's machine and can be skipped. The same checks therefore also run in the *CI/CD pipeline*, which becomes a gate that cannot be bypassed once merging requires it to pass.

### Runtime policy

A rule enforced by an engine in the running system at the moment someone tries a forbidden action, such as a firewall rule, a cloud security group, an identity and access policy, or *role-based access control (RBAC)* in a cluster. The rule itself is usually defined as code, but it takes effect only where it is enforced. It also catches changes that never went through a repository's checks, such as a manual change in a console or another team's pipeline.

### Secret scanning

Searching the working files and the whole Git history for keys, passwords, tokens, and certificates by matching known patterns. It runs in a *pre-commit hook* to stop a secret before it is committed and in the pipeline to catch what slipped through; Gitleaks and its successor Betterleaks are examples. A finding in the history means that the secret is already exposed and must be rotated (see *Secrets outside version control*).

### Static analysis

Checking code only by reading it, on a laptop, in a commit hook, or in a pipeline, without deploying or running anything. It finds policy violations, formatting problems, and security mistakes such as a storage bucket open to the public before they reach infrastructure; a *linter* is one kind of static analysis tool. It sees only the code and its inputs, so problems that appear when components from different teams and vendors meet in the running system need a *runtime policy*.
