
---

## **Aim**
To build a Flutter application that:
1. Shows quotes/thoughts dynamically  
2. Updates UI using **setState()**  
3. Demonstrates clean UI, styling, and layout concepts  

---

## **Procedure**
1. Created a new Flutter project using:
   ```flutter create quote_generator```

2. Opened the project in **VS Code**.

3. Inside the `lib` folder, created:
   - `quote_list.dart` for storing multiple quotes  
   - `home_screen.dart` for UI and logic  
   - Updated `main.dart` to set `HomeScreen` as the starting page  

4. Implemented:
   - A **Stateful Widget** to update the quote on button press  
   - A list of quotes stored as a simple Dart list  
   - Random quote selection using:
     ```dart
     Random().nextInt(quotes.length)
     ```

5. Styled the UI using:
   - **Text widgets**
   - **Padding & Center**
   - **ElevatedButton**
   - Custom fonts, colors, and alignment  

6. Tested the project on:
   - Android emulator  
   - Chrome browser using:
     ```flutter run -d chrome```

Output

![WhatsApp Image 2025-11-19 at 11 17 52_61c1fd54](https://github.com/user-attachments/assets/cd2fc040-04f1-48fe-8f9b-1f5d9db94bb7)

![WhatsApp Image 2025-11-19 at 11 17 54_4172ae62](https://github.com/user-attachments/assets/3c737f23-83dd-44b5-8d9a-f0aeb3933215)


