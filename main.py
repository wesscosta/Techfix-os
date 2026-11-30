import sys
from PySide6.QtWidgets import QApplication, QMessageBox
from ui.janela import Janela

def main():
    app = QApplication(sys.argv)
    db = None

    janela = Janela()
    janela.show()
    return app.exec()

if __name__ == "__main__":
    sys.exit(main())
