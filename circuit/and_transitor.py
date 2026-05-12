from gpiozero import DigitalOutputDevice
from time import sleep

# 回路図に基づいたGPIOの設定
# active_high=True (デフォルト) で、オンのときに3.3Vを出力します
pin1 = DigitalOutputDevice(17)
pin2 = DigitalOutputDevice(27)

def check_logic(a_state, b_state):
    print(f"入力: GPIO17={a_state}, GPIO27={b_state}")
    
    if a_state:
        pin1.on()
    else:
        pin1.off()
        
    if b_state:
        pin2.on()
    else:
        pin2.off()
    
    sleep(2)  # 状態を確認するために2秒待機

try:
    print("AND回路のテストを開始します...")
    
    # 4つのパターンを試す
    check_logic(False, False)
    check_logic(True,  False)
    check_logic(False, True)
    check_logic(True,  True)  # このときだけ、Q1・Q2が両方ONになる

    print("テスト完了")

finally:
    # 終了時にピンを安全に解放
    pin1.off()
    pin2.off()
