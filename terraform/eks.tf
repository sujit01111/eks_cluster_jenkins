module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  cluster_name = local.name


 
  endpoint_public_access = true

  cluster_aaddons ={
      coredns = {
          most_recent = true
      }
  }
  kube-proxy ={
    most_recent = true
  }

  vpc-cni = {
    most_recent = true
  }

  subnets_id = module/vpc.private_subnets_tags
  control_plane_subnets_ids = module.vpc.intro_subnets

  eks_managed_node_group_defaults = {
     ami_type = "AL2_x86-64"
     instance_types =["c7i-flex.large"]
     attach_cluster_primary_sequrity_group = true
  }
  eks_managed_node_groups =  {
    ss-cluster-wg ={
        min_size =1
        max_size = 2
        desired_size =1
        instance_types =["c7i-flex.large"]
        capacity_type = "SPOT"

        tags ={
            Extratag = "hello world"
        }
    }

    tags = local.tag
  }

}