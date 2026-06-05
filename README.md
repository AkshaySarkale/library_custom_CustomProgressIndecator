# library_flutter_custom_progress_indicator

A highly customizable Flutter progress indicator package providing animated circular and linear progress indicators with advanced visual effects, including gradients, success bursts, and orbiting widgets.

---

## When To Use

This package is designed for developers who need more than just the standard material progress indicators. It is ideal for:

- **File Download/Upload Progress**: Track data transfer with moving icons and success bursts.
- **Installation Progress**: Provide a polished feel to app setup or updates.
- **Game Loading Screens**: Use orbiting widgets to create engaging loading states.
- **E-commerce & Delivery**: Visualize order stages or delivery tracking on a map-like path.
- **Learning & Fitness Apps**: Show course completion or workout progress with percentage overlays.
- **Dashboard Analytics**: Create beautiful data visualizations for user metrics.

---

## Perfect For

✅ **E-commerce Apps**  
✅ **Delivery Apps**  
✅ **Download Managers**  
✅ **File Upload Systems**  
✅ **Dashboard Applications**  
✅ **Educational Apps**  
✅ **Games**  
✅ **Productivity Apps**  
✅ **Custom UI Projects**

---

## Features Table

| Feature | Support | Description |
| :--- | :---: | :--- |
| **Circular Progress** | ✅ | Fully animated circular indicator. |
| **Linear Progress** | ✅ | Animated linear bar with optional gradients. |
| **Success Burst** | ✅ | Particle ripple effect when progress reaches 100%. |
| **Orbiting Widgets** | ✅ | Attach any widget (Icon/Image) to follow the path. |
| **Percentage Overlay** | ✅ | Automatic percentage text in center or along path. |
| **Gradient Support** | ✅ | Apply `LinearGradient` to linear indicators. |
| **Custom Curves** | ✅ | Support for any `Curve` (Ease, Bounce, etc.). |
| **Border Radius** | ✅ | Rounded corners for linear indicators. |

---

## Parameters For CustomProgressIndicator.circular

| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `value` | `double?` | `null` | Progress (0.0 to 1.0). Null for indeterminate. |
| `color` | `Color?` | `null` | Main color of the indicator. |
| `backgroundColor` | `Color?` | `null` | Color of the background track. |
| `strokeWidth` | `double` | `4.0` | Thickness of the circle. |
| `showPercentage` | `bool` | `false` | Displays "XX%" in the center. |
| `movingWidget` | `Widget?` | `null` | Widget that follows the progress head. |
| `orbiting` | `bool` | `true` | If true, `movingWidget` orbits the path. |
| `showSuccessBurst` | `bool` | `false` | Triggers burst animation at 1.0. |
| `animationDuration` | `Duration` | `300ms` | Smoothing animation time. |
| `motionCurve` | `Curve` | `easeInOut` | Animation timing curve. |

---

## Parameters For CustomProgressIndicator.linear

| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `value` | `double?` | `null` | Progress (0.0 to 1.0). |
| `color` | `Color?` | `null` | Main color (ignored if gradient is used). |
| `gradient` | `Gradient?` | `null` | Multi-color gradient for the progress bar. |
| `minHeight` | `double?` | `null` | Height of the progress bar. |
| `borderRadius` | `BorderRadius` | `zero` | Corner rounding. |
| `movingWidget` | `Widget?` | `null` | Widget that follows the progress bar end. |
| `showSuccessBurst` | `bool` | `false` | Triggers burst animation at 1.0. |

---

## Parameters For CustomProgressIndicator.normal

| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `value` | `double?` | `null` | Progress value. |
| `color` | `Color?` | `null` | Indicator color. |
| `minHeight` | `double?` | `null` | Height of the bar. |
| `showSuccessBurst` | `bool` | `false` | Particle effect at completion. |

---

# Installation

Add the following to your `pubspec.yaml`:

```yaml
dependencies:
  library_flutter_custom_progress_indicator:
    git:
      url: https://github.com/Excelsior-Technologies-Community/library_flutter_custom_progress_indicator.git
```

---

# Import

```dart
import 'package:library_flutter_custom_progress_indicator/library_flutter_custom_progress_indicator.dart';
```

---

# Examples

### Basic Circular Example
```dart
CustomProgressIndicator.circular(
  value: 0.75,
  showPercentage: true,
  color: Colors.blue,
)
```

### Circular With Orbiting Widget
```dart
CustomProgressIndicator.circular(
  value: 0.6,
  movingWidget: Icon(Icons.rocket_launch, color: Colors.orange),
  orbiting: true,
)
```

### Circular With Success Burst
```dart
CustomProgressIndicator.circular(
  value: 1.0,
  showSuccessBurst: true,
  color: Colors.green,
)
```

### Gradient Linear Example
```dart
CustomProgressIndicator.linear(
  value: 0.8,
  gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
  borderRadius: BorderRadius.circular(10),
)
```

### Linear With Moving Widget
```dart
CustomProgressIndicator.linear(
  value: 0.5,
  movingWidget: Icon(Icons.delivery_dining, color: Colors.red),
  minHeight: 10,
)
```

---

# Full Demo Screen

```dart
import 'package:flutter/material.dart';
import 'package:library_flutter_custom_progress_indicator/library_flutter_custom_progress_indicator.dart';

class ProgressDemoScreen extends StatefulWidget {
  const ProgressDemoScreen({super.key});

  @override
  State<ProgressDemoScreen> createState() => _ProgressDemoScreenState();
}

class _ProgressDemoScreenState extends State<ProgressDemoScreen> {
  double _progress = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Custom Progress Demo')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Slider(
              value: _progress,
              onChanged: (v) => setState(() => _progress = v),
            ),
            const Text('Control Progress'),
            const SizedBox(height: 40),
            
            // Circular Demo
            CustomProgressIndicator.circular(
              value: _progress,
              showPercentage: true,
              showSuccessBurst: true,
              movingWidget: const Icon(Icons.star, color: Colors.amber),
            ),
            
            const SizedBox(height: 40),
            
            // Linear Gradient Demo
            CustomProgressIndicator.linear(
              value: _progress,
              gradient: const LinearGradient(colors: [Colors.cyan, Colors.indigo]),
              borderRadius: BorderRadius.circular(20),
              showSuccessBurst: true,
              movingWidget: const Icon(Icons.airplanemode_active),
            ),
            
            const SizedBox(height: 40),
            
            // Normal Demo
            CustomProgressIndicator.normal(
              value: _progress,
              color: Colors.deepOrange,
              showSuccessBurst: true,
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## Demo

<img src="assets/demo.gif" height="300" alt="Demo GIF">


---

## License

MIT License

Copyright (c) 2024 Excelsior Technologies Community

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
