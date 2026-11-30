from PySide6.QtWidgets import QTabWidget

class Janela(QTabWidget):
    def init(self):
        super().__init__()
        self.setWindowTitle("TechFix | Ordens de serviço")
        self.resize(1100,650)
        self.addTab("Clientes")
        self.addTab("Nova OS")
        self.addTab("Ordens de serviço")
        self.currentChanged.connect(self.atualizar_pagina)
        self.atualizar_pagina()
            
    def atualizar_pagina(self, indice):
        if indice >= 0:
            self.widget(indice).atualizar()
