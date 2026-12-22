# Chapter 3: Software Design Strategies & Methods

## 🎯 Chapter Objectives (章节目标)
The objectives of this chapter is to introduce the concepts of software architecture and design.
本章的目标是介绍软件架构与设计的概念。

After reading this chapter, you will be able to understand:
阅读本章后，你将能够理解以下内容：
- General Strategies
  通用策略
- Function Oriented Design (Structured Design)
  面向函数设计（结构化设计）
- Object-Oriented Design
  面向对象设计
- Component-Based Design (CBD)
  基于组件的设计（CBD）
- Data Structure-Centered Design
  以数据结构为中心的设计
- Aspect Oriented Design
  面向切面设计
- Service Oriented Architecture
  面向服务架构[cite: 2]

---

## 1. Software Design Strategies (软件设计策略)
While the software is being conceptualized from the software requirements into software implementation, a plan is chalked out to find the best possible design for implementing the intended solution.
在将软件从需求概念化为软件实现的过程中，需要制定一个计划，以找到实现预期解决方案的最佳设计。

There are multiple variants of software design strategies to guide the design process.
有多种不同的软件设计策略来指导设计过程。[cite: 3]

### General Strategies (通用策略)
Some often-cited examples of general strategies useful in the design process are:
设计过程中常用的一些通用策略包括：
- **Divide-and-conquer and stepwise refinement**
  分治法与逐步求精
- **Top-down vs. bottom-up strategies**
  自顶向下与自底向上策略
- **Data abstraction and information hiding**
  数据抽象与信息隐藏
- **Use of heuristics (such as "trial-by-error" or "using a rule-of-thumb")**
  使用启发式方法（如“试错法”或“经验法则”）
- **Use of patterns and pattern languages**
  使用模式与模式语言
- **Use of an iterative and incremental approach**
  使用迭代与增量的方法[cite: 4]

---

## 2. Function-Oriented (Structured) Design (面向函数/结构化设计)
The system is comprised of many smaller sub-systems known as functions.
系统由许多称为“函数”的较小子系统组成。

These functions are capable of performing significant tasks in the system, and the system is considered as a top view of all functions.
这些函数能够执行系统中的重要任务，系统被视为所有函数的顶层视图。

Function-oriented design is mostly based on the "divide and conquer" methodology, where a problem is broken into several small problems and each small problem is individually solved until the whole problem is solved using an iterative top-down approach.
面向函数设计主要基于“分治法”方法论，即通过迭代的自顶向下方法，将一个大问题分解为若干小问题，并逐一解决，直到整个问题得到解决。

This design mechanism divides the whole system into smaller functions, which provides means of abstraction by concealing the information and their operation.
这种设计机制将整个系统划分为较小的函数，通过隐藏信息及其操作来提供抽象手段。

These functional modules can share information among themselves by means of information passing and using information available globally.
这些功能模块可以通过信息传递以及使用全局可用信息来相互共享信息。[cite: 5]

Function-oriented design works well where the system state does not matter and programs/functions work on input rather than on a state.
面向函数设计非常适合系统状态不重要、且程序或函数基于输入而非状态进行工作的场景。

In this design approach, the system state (data maintained by the system) is centralized and is shared by these functions.
在这种设计方法中，系统状态（由系统维护的数据）是集中式的，并由这些函数共享。

It conceals the details of an algorithm in a function, but system state information is not hidden.
它隐藏了函数内部的算法细节，但系统状态信息并没有被隐藏。[cite: 6]

### Design Notations (设计表示法)
Typically employed after structured analysis, where the main purpose is to derive a structure chart from data flow diagrams (DFDs).
通常在结构化分析之后使用，其主要目的是从数据流图（DFDs）推导出结构图。

Design notations that may be involved:
可能涉及的设计表示法包括：
- DFD (Data Flow Diagram)
  数据流图
- Data Dictionary
  数据字典
- Structured Chart
  结构图
- Pseudocode
  伪代码[cite: 8]

### Structured Chart (结构图)
- Used in Architectural Design.
  用于架构设计。
- Shows decomposition of program into modules (Procedure/void method, Function, Information Hiding Module).
  展示程序如何分解为模块（过程/无返回值方法、函数、信息隐藏模块）。
- Shows module calling structure.
  展示模块的调用结构。
- Defines interfaces between modules (Input parameters, Output parameters).
  定义模块之间的接口（输入参数、输出参数）。[cite: 9]

### Activities (主要活动)
- **Data-flow design:** Model the data processing in the system using data-flow diagrams (DFDs).
  **数据流设计**：使用数据流图（DFDs）对系统中的数据处理进行建模。
- **Structural decomposition:** Model how functions are decomposed to sub-functions using graphical structure charts.
  **结构分解**：使用图形化结构图对函数如何分解为子函数进行建模。
- **Detailed design description:** The entities in the design and their interfaces are described in detail.
  **详细设计描述**：详细描述设计中的实体及其接口。[cite: 11]

### Pros and Cons (优缺点)
- **Pros:** Modules are highly functional; best suited when state information is not pervasive.
  **优点**：模块功能性强；最适合状态信息不普遍存在的场景。
- **Cons:** Data decisions must be made earlier; changes in data ripple through the entire structure; little chance for reusability.
  **缺点**：必须较早做出数据决策；数据的变动会波及整个结构；可重用性机会较低。[cite: 12]

---

## 3. Object-Oriented Design (面向对象设计)
Object-oriented design works around the entities and their characteristics instead of functions involved in the software system.
面向对象设计围绕着实体及其特征展开，而不是围绕软件系统中涉及的函数。

The system is decomposed into a set of objects that cooperate and coordinate with each other to implement the desired functionality.
系统被分解为一组相互协作与协调的对象，以实现所需的功能。

The system state is decentralized and each object is held responsible for maintaining its own state.
系统状态是分散式的，每个对象负责维护自己的状态。[cite: 13]

Based on the idea of information hiding, the system is viewed as a set of interacting objects with their own private state.
基于信息隐藏的思想，系统被视为一组具有各自私有状态的交互对象。

Objects communicate by calling on services offered by other objects rather than sharing variables, which reduces the overall system coupling.
对象通过调用其他对象提供的服务进行通信，而不是共享变量，这降低了系统的整体耦合度。[cite: 14]

### Core Concepts (核心概念)
- **Objects:** All entities involved in the solution design.
  **对象**：解决方案设计中涉及的所有实体。
- **Classes:** A class is a generalized description of an object.
  **类**：类是对对象的泛化描述。
- **Encapsulation:** Information hiding.
  **封装**：信息隐藏。
- **Inheritance:** Create generalized classes from specific ones.
  **继承**：从具体类创建泛化类（或派生子类）。
- **Polymorphism:** Methods performing similar tasks but varying in arguments can be assigned the same name.
  **多态**：执行相似任务但参数不同的方法可以赋予相同的名称。[cite: 14]

---

## 4. Component-Based Design (基于组件的设计, CBD)
An approach to software development that relies on reuse using reusable software "components".
一种依赖可重用软件“组件”进行复用的软件开发方法。

It emerged from the failure of Object-oriented development to support effective reuse, because single object classes are too detailed and specific.
它源于面向对象开发未能有效支持复用，因为单个对象类过于细致和具体。

Instead of inheritance (or interfaces), component-based design utilizes object composition.
基于组件的设计不使用继承（或接口），而是利用对象组合。[cite: 15]

### What is a Component? (什么是组件？)
A software component is an independent unit, having well-defined interfaces and dependencies that can be composed and deployed independently.
软件组件是一个独立的单元，具有明确定义的接口和依赖关系，可以独立组合和部署。

It is an independent executable entity made up of one or more executable objects, such as a software package, a web service, a web resource, or a module encapsulating related functions/data.
它是一个由一个或多个可执行对象组成的独立可执行实体，例如软件包、Web 服务、Web 资源或封装了相关函数/数据的模块。[cite: 16]

A component is a higher-level concept usually incorporating more than one class, and it does not have to be compiled before it is used with other components.
组件是一个更高层次的概念，通常包含多个类，并且在与其他组件一起使用之前不需要进行编译。

The process of creating components for reuse is called domain engineering.
创建可重用组件的过程称为领域工程。[cite: 17]

### Component Characteristics (组件特征)
- **Encapsulation:** Its inner workings must be hidden from the outside world.
  **封装性**：其内部工作原理必须对外部世界隐藏。
- **Reusable:** Can be used in different application contexts to reduce development effort.
  **可重用性**：可在不同的应用上下文中使用，以减少开发新应用的工作量。
- **Replaceable:** Able to replace, or be replaced by, other existing components providing at least the same services.
  **可替换性**：能够替换其他现有组件或被其替换（新组件至少提供相同的服务）。[cite: 18]
- **Interoperable:** Its services must be accessible on any platform.
  **互操作性**：其服务必须在任何平台上都可访问。
- **Extensible:** Can be extended from existing components to provide new behavior.
  **可扩展性**：可以从现有组件扩展以提供新的行为。
- **Independent:** Designed to have minimal dependencies; external needs are explicitly set out in a 'requires' interface.
  **独立性**：设计为对其他组件的依赖最小；外部需求必须在 `requires` 接口规范中明确列出。[cite: 19]
- **Composable:** All external interactions take place through publicly defined interfaces.
  **可组合性**：所有外部交互都必须通过公开定义的接口进行，并提供自身方法与属性的外部访问信息。
- **Standardized:** Conforms to a standard component model (defining interfaces, metadata, documentation, composition, and deployment).
  **标准化**：符合标准的组件模型（定义接口、元数据、文档、组合和部署）。
- **Not context specific:** Designed to operate in different environments and contexts.
  **非特定上下文**：设计为在不同的环境和上下文中运行。[cite: 20]
- **Deployable:** Must be self-contained and able to operate as a stand-alone entity (usually binary).
  **可部署性**：必须是自包含的，能够作为独立实体在组件平台上运行（通常是二进制形式）。
- **Documented:** Fully documented (syntax and semantics of all interfaces) so users can decide if it meets their needs.
  **文档化**：必须有完整的文档记录（所有接口的语法和语义），以便潜在用户判断其是否满足需求。[cite: 21]

### Component Interfaces (组件接口)
It should be a black-box, with only its interface to define what services it requires, what it provides, how to access them, and where it can be deployed.
组件应该是一个黑盒，仅通过接口定义它需要什么服务、提供什么服务、如何访问以及可在何处部署。[cite: 22]

- **Provides interface:** Defines the services provided by the component to other components (essentially the component API).
  **提供接口（Provides interface）**：定义组件提供给其他组件的服务（本质上就是组件 API）。
- **Requires interface:** Defines what services must be made available for the component to execute as specified, without defining how they are provided.
  **需求接口（Requires interface）**：定义组件按规范执行所必须具备的外部服务，而不定义这些服务如何实现。[cite: 24]

### Component Views (组件视图)
- **Object-oriented View:** A component is viewed as a set of one or more cooperating classes.
  **面向对象视图**：组件被视为一组一个或多个相互协作的类。[cite: 27]
- **Conventional View:** Viewed as a functional element/module integrating processing logic, internal data structures, and an interface.
  **传统视图**：被视为一个集成了处理逻辑、内部数据结构和接口的功能元素或模块。[cite: 28]
- **Process-related View:** The system is built from existing components maintained in a library rather than created from scratch (e.g., UI controls, utility components, EJB, .NET, CORBA).
  **流程相关视图**：系统由库中维护的现有组件构建而成，而不是从头创建（例如 UI 控件、工具组件、EJB、.NET、CORBA 组件等）。[cite: 29, 30]

### CBD Functionality Problems (CBD 功能性问题)
- **Overlapping Functionality:** Two or more components provide the same system function, causing maintenance and upgrading problems.
  **功能重叠**：两个或多个组件提供相同的系统功能，给系统维护和升级带来问题。[cite: 31]
- **Missing Functionality:** Total functionality available from the system is less than required (solved by finding or creating another component).
  **功能缺失**：系统提供的总功能少于所需功能（通过寻找或创建另一个组件来解决）。[cite: 32]
- **Redundant Functionality:** Components provide extra unwanted services; it is sounder to isolate and disable them, though it may be difficult.
  **功能冗余**：组件提供了超出选择基础的额外服务；最好是隔离并禁用这些不需要的功能，尽管这可能很难实现。[cite: 33]

---

## 5. Data-Structure Centered Design (以数据结构为中心的设计)
A structured software design technique (e.g., Jackson, Warnier-Orr) wherein the architecture of a system is derived from analysis of the structure of the data sets rather than from the function it performs.
一种结构化软件设计技术（例如 Jackson、Warnier-Orr），其系统架构来源于对数据集结构的分析，而不是来源于它执行的功能。

The software engineer first describes the input and output data structures (e.g., using Jackson's structure diagrams) and then develops the program's control structure based on these diagrams.
软件工程师首先描述输入和输出数据结构（例如使用 Jackson 结构图），然后基于这些数据结构图开发程序的控制结构。

Various heuristics are proposed to deal with special cases, such as mismatches between input and output structures.
针对特殊情况（例如输入和输出结构不匹配）提出了各种启发式方法。[cite: 34]

---

## 6. Aspect-Oriented Software Development (面向切面软件开发, AOSD)
An emerging software development technology that seeks new modularizations to isolate secondary or supporting functions from the main program's business logic.
一种新兴的软件开发技术，寻求新的模块化方式，以将辅助或支持性功能与主程序的业务逻辑隔离开来。

It focuses on the identification, specification, and representation of cross-cutting concerns and their modularization into separate functional units (aspects), as well as automated composition.
它专注于识别、规范和表示横切关注点，并将其模块化为独立的功能单元（切面），以及将其自动组合到系统中。[cite: 36]

- **Aspect:** A module or class-like structure that encapsulates cross-cutting concerns (can be static/dynamic, have fields, methods, pointcuts, advice, and inter-type declarations).
  **切面（Aspect）**：封装横切关注点的模块或类似类的结构（可以是静态/动态的，拥有字段、方法、切入点、通知和类型间声明）。[cite: 37]
- **Advice:** The action taken by an aspect at a particular join point. Five types: `Before`, `After`, `After Returning`, `Around`, `After Throwing`.
  **通知（Advice）**：切面在特定连接点（Join Point）采取的操作。共有五种类型：`Before`、`After`、`After Returning`、`Around`、`After Throwing`。[cite: 40]

### Concerns (关注点)
A concern is an area of interest or focus in a system (e.g., business logic, performance, data persistence, logging, authentication, security, error-checking).
关注点是系统中令人感兴趣或关注的领域（例如业务逻辑、性能、数据持久化、日志记录、身份验证、安全性、错误检查等）。[cite: 41, 42]

- **Core Concerns:** Functional concerns related to the primary purpose of a system (core business, domain-specific, functional requirements).
  **核心关注点**：与系统主要目的相关的功能性关注点（核心业务、特定领域、功能需求）。
- **Secondary Concerns:** Functional concerns reflecting non-functional and Quality of Service (QoS) requirements.
  **次要关注点**：反映非功能性需求和服务质量（QoS）需求的功能性关注点。[cite: 44]

### Separation of Concerns (关注点分离, SoC)
Keeping the code for each concern separate so changing the interface does not require changing the business logic code, and vice versa.
将每个关注点的代码分开保存，这样更改接口就不需要更改业务逻辑代码，反之亦然。[cite: 46]

The principle states that software should be organized so that each program element does one thing and one thing only.
该原则指出，软件的组织方式应该使每个程序元素只做一件事。

Benefits: reduces complexity, promotes traceability, limits the impact of change, facilitates reuse, and simplifies component integration (e.g., MVC design).
好处：降低复杂性、提高可追溯性、限制变更影响、促进重用并简化组件集成（例如 MVC 设计）。[cite: 48, 49, 50]

### Cross-Cutting Concerns (横切关注点)
Concerns whose implementation cuts across a number of program components, leading to complexity because changes are not localized.
其实现横跨多个程序组件的关注点，由于更改无法局部化，因此会导致复杂性增加。[cite: 51]

- **Scattering (Code Scattering):** When similar code is distributed throughout many program modules, risking misuse and inconsistencies.
  **分散（代码分散）**：相似的代码分布在许多程序模块中，存在误用和不一致的风险。[cite: 53]
- **Tangling (Code Tangling):** When two or more concerns are implemented in the same body of code or component, making it difficult to understand and maintain.
  **纠缠（代码纠缠）**：两个或多个关注点在同一个代码块或组件中实现，使其难以理解和维护。[cite: 55]

---

## 7. Service-Oriented Architecture (面向服务架构, SOA)
A way to build distributed software using web services executed on distributed computers.
一种使用在分布式计算机上执行的 Web 服务来构建分布式软件的方法。

A service is a function that is well-defined, self-contained, and does not depend on the context or state of other services.
服务是一个定义良好、自包含且不依赖于其他服务上下文或状态的功能。

Services are very loosely coupled, hide information about how they work, and act as the endpoint of a connection.
服务之间非常松耦合，隐藏了它们如何工作的内部信息，并充当连接的端点。[cite: 57]

These services communicate with each other (simple data passing or coordinating activities) via a service provider and a service consumer.
这些服务通过服务提供者（Service Provider）和服务消费者（Service Consumer）相互通信（简单的数据传递或协调活动）。[cite: 58]

### Layout of SOA (SOA 架构组成)
- **Application Frontend** (应用前端)
- **Service** (服务)
  - Contract (契约)
  - Implementation: Business Logic & Data Store (实现：业务逻辑与数据存储)
  - Interface (接口)
- **Service Repository** (服务注册库/存储库)
- **Service Bus** (服务总线)[cite: 59]

---

## 📝 Summary (总结)
This chapter presented software design strategies including Function-oriented (structured) design, Object-oriented design, Component-based design (CBD), Data-structure centered design, Aspect-oriented software development, and Service-oriented architecture.
本章介绍了多种软件设计策略，包括面向函数（结构化）设计、面向对象设计、基于组件的设计（CBD）、以数据结构为中心的设计、面向切面软件开发以及面向服务架构。[cite: 60]
