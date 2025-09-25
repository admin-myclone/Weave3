# Weave3

A modern Flutter application for blockchain-based sense path tracking and management.

## Architecture Overview

Weave3 is built with a modular, scalable architecture that emphasizes maintainability and reactivity. The application uses Riverpod for state management and follows a clean separation of concerns.

### Core Components

#### 1. Blockchain Core (`packages/block_chain`)

The blockchain core is responsible for managing blocks, senses, and the chain state:

- **Chain**: Singleton class that manages the blockchain, including:
  - Block writing and reading
  - Sense management
  - Event streaming via `blockWritten` events
  - Efficient dirty state tracking to minimize I/O operations

- **BlockExt/BlobExt**: Extensions for working with blocks and blobs, providing additional functionality beyond the protobuf-generated classes.

- **FS**: Handles filesystem operations for the blockchain, managing the mapping between sense paths and blocks.

- **Indexer**: Organizes blocks by day for efficient retrieval and management.

#### 2. Portal System (`lib/portal`)

The portal system is responsible for visualizing and interacting with the blockchain:

- **Dispatcher**: Tracks sense paths that have not been updated by the clone and manages the dispatch queue.
  - Listens to `blockWritten` events from the Chain
  - Maintains a queue of paths to dispatch
  - Provides methods to dispatch paths and check dispatch status

- **PortalController**: Controls the portal UI and interaction, managing:
  - Scrolling behavior
  - Chain visualization
  - Tether interactions

- **FeedLoader**: Loads and displays the feed of blocks, with automatic scrolling to show the latest content.

#### 3. Sense Management (`packages/sense`)

Manages the creation and processing of senses:

- **Sensors**: Provides interfaces for different types of sensors (image, text, etc.)
- **Panel**: UI components for displaying and interacting with senses
- **SenseExt**: Extensions for working with sense objects

#### 4. Application Lifecycle (`lib/app_lifecycle_manager.dart`)

Manages the application lifecycle and ensures proper resource disposal:

- Implements `WidgetsBindingObserver` to handle app state changes
- Disposes of singleton instances and resources when the app is shutting down
- Prevents memory leaks and ensures clean app termination

### State Management

Weave3 uses Riverpod for state management, providing:

- Reactive updates to UI based on state changes
- Provider-based dependency injection
- Efficient widget rebuilds

### Event Flow

1. Senses are added to the Chain via `addSenses()`
2. Chain marks itself as dirty and writes blocks when needed
3. When blocks are written, `blockWritten` events are emitted
4. Dispatcher listens to these events and updates its queue
5. UI components (FeedLoader, etc.) react to these events and update accordingly

### Logging and Debugging

The application uses `pretty_logger` for comprehensive logging:

- Tracks widget builds and important operations
- Aids in debugging and performance monitoring
- Provides different log levels for development and production

## Technical Stack

- **Language**: Dart
- **Framework**: Flutter
- **State Management**: Riverpod
- **Data Format**: Protocol Buffers (via weave_proto)
- **Authentication**: Firebase
- **Storage**: Local filesystem with atomic file operations
- **Concurrency**: Mutex-based thread safety

## Development Guidelines

1. **Modularity**: Keep components focused and independent
2. **Reactivity**: Use streams and providers for reactive updates
3. **Resource Management**: Properly dispose of resources
4. **Error Handling**: Use explicit error handling and logging
5. **Testing**: Write tests for critical components

## Getting Started

1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Configure environment variables in `.env` file
4. Run `flutter run` to start the application

## Project Structure

```
weave3/
├── lib/                    # Main application code
│   ├── auth/               # Authentication components
│   ├── debug/              # Debugging tools
│   ├── portal/             # Portal UI and logic
│   ├── widgets/            # Reusable UI components
│   ├── app_lifecycle_manager.dart  # App lifecycle handling
│   └── main.dart           # Application entry point
├── packages/               # Internal packages
│   ├── block_chain/        # Blockchain implementation
│   ├── common/             # Shared utilities
│   ├── pretty_logger/      # Logging system
│   ├── pulse/              # Event system
│   ├── sense/              # Sense management
│   ├── weave_annotations/  # Code generation annotations
│   ├── weave_generators/   # Code generators
│   └── weave_proto/        # Protocol buffer definitions
└── pubspec.yaml            # Project dependencies
```
