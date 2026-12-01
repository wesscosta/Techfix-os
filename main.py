import sys
from PySide6.QtWidgets import QApplication, QMessageBox
from ui.janela import Janela

def main():
    app = QApplication(sys.argv)
    db = None
    try:
        janela = Janela(db)
        janela.show()
        return app.exec()
    except Exception as erro:
        QMessageBox.critical(None,"Erro ao iniciar", str(erro))
        return 1
    finally:
        if db is not None:
            db.close()
            
if __name__ == "__main__":
    sys.exit(main())
