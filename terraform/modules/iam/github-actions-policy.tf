# ECR Push/Pull
# resource "aws_iam_role_policy_attachment" "ecr" {
#   role       = aws_iam_role.github_actions.name
#   policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
# }

# # EKS Describe (kubeconfig)
# resource "aws_iam_role_policy_attachment" "eks" {
#   role       = aws_iam_role.github_actions.name
#   policy_arn = "arn:aws:iam::aws:policy/AmazonEKSReadOnlyAccess"
# }


# 3️⃣ Attach Policies for ECR (push/pull Docker images)
resource "aws_iam_role_policy_attachment" "ecr" {
  role       = aws_iam_role.github_actions.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
}

# 4️⃣ Attach Policies for EKS (cluster access)
resource "aws_iam_role_policy_attachment" "eks" {
  role       = aws_iam_role.github_actions.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}

# Optional: Attach Node Group Policy if your workflow needs to manage nodes
resource "aws_iam_role_policy_attachment" "eks_worker" {
  role       = aws_iam_role.github_actions.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
}
