# 1. Resource Groupe
module "resource_group" {
  source   = "../child_module_Resource_groupe"
  rg_=var.rg
  
  
}


# 2. Virtual Network
module "vnet" {
  depends_on = [ module.resource_group ]
  source              = "../child_module_vnet"
  vnet_name           = var.vnet

}

# 3. Subnet
module "subnet" {
  depends_on = [module.vnet ]
  source              = "../child_module_Subnet"
  subnet_name         = "frontend_subnet"
 subnet=var.subnet
}

# 4. Public IP
module "public_ip" {
  depends_on = [ module.subnet ]
  source              = "../child_module_Public_Ip"
  pip_name            = "pip-dev"
  public_ip=var.public_ip
}


# 5. Network Interface (NIC)
module "nic" {
  depends_on = [ module.public_ip ]
  source               = "../child_module_Nic"
  nic_name             = "nic-dev"
  nic=var.nic

}

# 6. Network Security Group
module "nsg" {
depends_on = [ module.nic ]
  source              = "../child_module_Nsg"
  nsg_name            = "nsg-dev"
  nsg=var.nsg
}

# 7. Bastion
module "bastion" {
depends_on = [ var.nsg ]
  source              = "../child_module_Basition"
  bastion_name        = "bastion-dev"
  bastion=var.bastion
 
}
# 7. Vertual_Machine
