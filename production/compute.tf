module "prod_compute_1" {
  source  = "app.terraform.io/Niveditha_DevSecOpS/Compute/aws"
  version = "1.0.0"
  environment = module.prod_vpc_1.environment
  amis = { eu-west-1 = "ami-0324bce2436ce02b2"
    eu-west-2 = "ami-09dbc7ce74870d573"
  }
  aws_region      = var.aws_region
  instance_type   = "t2.nano"
  key_name        = "Server1-keypair"
  public_subnets  = module.prod_vpc_1.public_subnets_id
  private_subnets = module.prod_vpc_1.private_subnets_id
  sg_id           = module.prod_sg_1.sg_id
  vpc_name        = module.prod_vpc_1.vpc_name
  #elb_listener         = module.prod_elb_1.elb_listner
  #elb_listener_public  = module.prod_elb_1_public.elb_listener
  iam_instance_profile = module.prod_iam_1.instprofile
}

module "prod_elb_1" {
   source  = "app.terraform.io/Niveditha_DevSecOpS/elb/aws"
  version = "1.0.0"
  environment     = module.prod_vpc_1.environment
  nlbname         = "prod-nlb"
  subnets         = module.prod_vpc_1.public_subnets_id
  tgname          = "prod-nlb-tg"
  vpc_id          = module.prod_vpc_1.vpc_id
  private_servers = module.prod_compute_1.private_servers
}

module "prod_elb_1_public" {
   source  = "app.terraform.io/Niveditha_DevSecOpS/elb/aws"
  version = "1.0.0"
  environment     = module.prod_vpc_1.environment
  nlbname         = "prod-nlb-public"
  subnets         = module.prod_vpc_1.public_subnets_id
  tgname          = "prod-nlb-tg-public"
  vpc_id          = module.prod_vpc_1.vpc_id
  private_servers = module.prod_compute_1.public_servers
}

module "prod_iam_1" {
   source  = "app.terraform.io/Niveditha_DevSecOpS/iam/aws"
  version = "1.0.0"
  environment         = module.prod_vpc_1.environment
  rolename            = "SaiTMRole"
  instanceprofilename = "SaiTMinstprofile"
}