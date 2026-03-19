# Find-It App

**MVP for Find-It Demo - Deadline March 27th**

Find-It is a sleek, Bluetooth-focused device manager designed to help users track and organize their peripheral devices with custom metadata.

## 🎨 Design & Theme
The application follows a consistent premium theme:
*   **Primary Color:** Gold (`#D4AF37`)
*   **Secondary Color:** Gold Shadow (`#B8960C`)
*   **Background:** Eggshell (`#F4F1E8`)
*   **UI Components:** Rounded corners (8-20px radius), subtle shadows, and a clean minimalist aesthetic.

## 🚀 Major Implementations

### 1. Bluetooth Device Management
*   **Scanning:** Utilizes `flutter_blue_plus` to scan for nearby Bluetooth Low Energy (BLE) devices.
*   **Permissions:** Integrated `permission_handler` to manage Bluetooth and Location permissions required for scanning on Android/iOS.
*   **Custom Pairing:** Users can "pair" discovered devices by assigning them a **Custom Name** and a **Description** (e.g., "Living Room TV", "Office Headphones").
*   **Persistent Display:** A dedicated Devices tab displays the custom name, description, and original device name.

### 2. Multi-Page Navigation
*   **Home Page:** A welcoming landing screen with the app's branding and theme.
*   **Devices Page:** The core functional area for scanning, adding, and viewing your list of tracked items.
*   **Profile Page:** A placeholder for user settings and account management.
*   **Bottom Navigation Bar:** Seamless transition between the three main sections.

### 3. Responsive UI Components
*   **Custom Input Fields:** Themed text fields for naming devices.
*   **Themed Cards:** List items for devices featuring icons and styled text.
*   **Floating Sheets:** Bottom sheet integration for the device discovery process.

## 🛠 Tech Stack
*   **Framework:** Flutter (Dart)
*   **Plugins:**
    *   `flutter_blue_plus`: Bluetooth connectivity.
    *   `permission_handler`: Permission management.

## 📖 Instructions for Use

### Prerequisites
*   A physical Android or iOS device (Bluetooth features cannot be fully tested on a simulator).
*   Bluetooth and Location services enabled on the device.

### Step-by-Step Guide
1.  **Launch the App:** You will land on the Home screen.
2.  **Navigate to Devices:** Tap the **Devices** (Bluetooth icon) in the bottom navigation bar.
3.  **Scan for Devices:**
    *   Tap the **+** icon in the top right or the "PAIR NEW DEVICE" button.
    *   Grant the requested permissions if prompted.
    *   Wait for the scan to populate the list of nearby devices.
4.  **Pair & Personalize:**
    *   Tap on a device from the scan results.
    *   In the popup dialog, enter a **Custom Name** and a **Description**.
    *   Tap **Save**.
5.  **Manage List:** Your device now appears in the main list on the Devices page with your custom information.

---
*Developed for the Find-It Demo MVP.*
