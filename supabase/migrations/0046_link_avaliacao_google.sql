-- Link de avaliação do Google da loja. Se preenchido, ao clicar em "Marcar como entregue"
-- abre o WhatsApp do cliente com o pedido de avaliação e o link.
alter table lojas add column if not exists link_avaliacao_google text
  check (link_avaliacao_google is null or link_avaliacao_google ~* '^https?://');
