param(
	[Parameter(Mandatory=$true)]
	[int]$Weight,
	[string]$Namespace = "default",
	[string]$IngressName = "canary-ingress-canary"
)

if ($Weight -lt 0 -or $Weight -gt 100) {
	Write-Error "Weight must be between 0 and 100"
	exit 1
}

# Patch the ingress annotation
Write-Host "Setting canary weight to $Weight% on ingress/$IngressName in namespace $Namespace"
kubectl annotate ingress $IngressName -n $Namespace "nginx.ingress.kubernetes.io/canary-weight=$Weight" --overwrite
