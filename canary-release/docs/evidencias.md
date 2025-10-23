# Evidencias - Canary Release Demo

Incluye capturas y resultados de las pruebas realizadas para demostrar la progresión de tráfico entre V1 y V2.

Checklist de evidencias:

- [ ] Captura de pods: `kubectl get pods -l app=canary-app -o wide`
- [ ] Captura de servicios: `kubectl get svc svc-v1 svc-v2 -o wide`
- [ ] Captura del ingress: `kubectl describe ingress canary-ingress`
- [ ] Valores de anotaciones `canary-weight` en cada etapa
- [ ] Resultados del script de curling (nº peticiones y conteo v1/v2) para cada etapa:
  - Etapa 1: 95% v1 / 5% v2
  - Etapa 2: 90% v1 / 10% v2
  - Etapa 3: 85% v1 / 15% v2
  - Etapa 4: 70% v1 / 30% v2

Recomendación para la captura: realizar 200 peticiones por etapa y anotar el conteo. Adjuntar screenshots del terminal y del dashboard de Minikube si es posible.

Conclusiones: (completar después de las pruebas)
