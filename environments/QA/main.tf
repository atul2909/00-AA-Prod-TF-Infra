module "eks" {
  # Use double slashes (//) to specify the internal folder path
  source = "git::https://github.com/atul2909/my-module.git//my-module?ref=v1.0.1"

  cluster_name = "qa-eks-cluster"
  environment  = "qa"

  vpc_id     = aws_vpc.atul-vpc-tf.id
  subnet_ids = [aws_subnet.private_subnet.id]

  desired_size = 2
}