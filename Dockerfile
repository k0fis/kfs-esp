FROM ghcr.io/catthehacker/ubuntu:act-22.04

# arduino-lint
RUN curl -fsSL https://raw.githubusercontent.com/arduino/arduino-lint/main/etc/install.sh | BINDIR=/usr/local/bin sh

# arduino-cli
RUN curl -fsSL https://raw.githubusercontent.com/arduino/arduino-cli/master/install.sh | BINDIR=/usr/local/bin sh

# cppcheck
RUN apt-get update && apt-get install -y --no-install-recommends cppcheck && rm -rf /var/lib/apt/lists/*

# Board cores (the slow part — cached in image)
RUN arduino-cli config init && \
    arduino-cli config add board_manager.additional_urls \
      "https://arduino.esp8266.com/stable/package_esp8266com_index.json" \
      "https://espressif.github.io/arduino-esp32/package_esp32_index.json" && \
    arduino-cli core update-index && \
    arduino-cli core install arduino:avr && \
    arduino-cli core install esp8266:esp8266 && \
    arduino-cli core install esp32:esp32

# Libraries — ESP
RUN arduino-cli lib install "WiFiManager" && \
    arduino-cli lib install "DHT sensor library" && \
    arduino-cli lib install "Adafruit Unified Sensor" && \
    arduino-cli lib install "Sensirion I2C SCD4x" && \
    arduino-cli lib install "Sensirion Core"

# Libraries — Fan Control (Arduino AVR)
RUN arduino-cli lib install "OneWire" && \
    arduino-cli lib install "DallasTemperature"
