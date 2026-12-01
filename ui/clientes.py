from PySide6.QtWidgets import QFormLayout, QLineEdit, QVBoxLayout, QWidget
from ui.componentes import botao, tabela

class PaginaClientes(QWidget):
    def __init__(self,db):
        super().__init__()
        self.db=db
        layout = QVBoxLayout(self)
        form = QFormLayout()
        self.nome = QLineEdit()
        self.telefone = QLineEdit()
        form.addRow("Nome:", self.nome)
        form.addRow("Telefone com DDD",self.telefone)
        form.addRow(botao("Salvar cliente", self.salvar))
        layout.addLayout(form)
        self.tabela = tabela(["ID", "Nome" , "Telefone"])
        layout.addWidget(self.tabela)
        
