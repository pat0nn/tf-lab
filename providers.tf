provider "azurerm" {
  features {
    # Mặc định dùng thông tin từ `az login`
    # (tuỳ chọn)
    # subscription_id = var.subscription_id
    # tenant_id       = var.tenant_id
  }
}