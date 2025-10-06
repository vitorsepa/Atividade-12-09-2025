As relações entre entidades utilizam ON DELETE CASCADE para garantir que dados dependentes sejam removidos automaticamente (ex: contas vinculadas a clientes).

Em alguns casos, foi usado ON UPDATE CASCADE para manter consistência em atualizações de chaves.

A tabela TELEFONE_CLIENTE foi incluída apenas se houver dados disponíveis.

Cada tabela possui ao menos um INSERT para testes iniciais.