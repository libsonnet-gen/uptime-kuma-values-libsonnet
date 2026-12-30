{
  externalDatabase: {
    // Default: `"uptime_kuma"`
    withDatabase(database): { externalDatabase+: { database: database } },
    // Default: `false`
    withEnabled(enabled): { externalDatabase+: { enabled: enabled } },
    // Default: `""`
    withExistingSecret(existingSecret): { externalDatabase+: { existingSecret: existingSecret } },
    // Default: `"password"`
    withExistingSecretPasswordKey(existingSecretPasswordKey): { externalDatabase+: { existingSecretPasswordKey: existingSecretPasswordKey } },
    // Default: `"username"`
    withExistingSecretUsernameKey(existingSecretUsernameKey): { externalDatabase+: { existingSecretUsernameKey: existingSecretUsernameKey } },
    // Default: `""`
    withHostname(hostname): { externalDatabase+: { hostname: hostname } },
    // Default: `""`
    withPassword(password): { externalDatabase+: { password: password } },
    // Default: `3306`
    withPort(port): { externalDatabase+: { port: port } },
    // Default: `"mariadb"`
    withType(type): { externalDatabase+: { type: type } },
    // Default: `"uptime_kuma"`
    withUsername(username): { externalDatabase+: { username: username } },
  },
  // Gateway API HTTPRoute configuration, can be used instead of the Ingress. Requires the Gateway API CRDs to be installed in the cluster. ref: https://gateway-api.sigs.k8s.io/api-types/httproute/
  httpRoute: {
    // Transforms each element using the function f.
    mapHostnames(f): { httpRoute+: { hostnames: std.map(f, super.hostnames) } },
    // Transforms each element using the function f.
    mapParentRefs(f): { httpRoute+: { parentRefs: std.map(f, super.parentRefs) } },
    // Transforms each element using the function f.
    mapRules(f): { httpRoute+: { rules: std.map(f, super.rules) } },
    // Helpers to construct a single item of `rules`.
    //
    // HTTPRoute rules. If a rule specifies no backendRefs, the Uptime-Kuma Service is used as the backend automatically. Additional rule fields such as filters or timeouts are passed through as-is.
    rules: {
      // Transforms each element using the function f.
      mapMatches(f): { matches: std.map(f, super.matches) },
      // Helpers to construct a single item of `matches`.
      matches: {
        path: {
          // Default: `"PathPrefix"`
          withType(type): { path+: { type: type } },
          // Default: `"/"`
          withValue(value): { path+: { value: value } },
        },
        withPath(path): { path: path },
        // **Note:** This function merges passed data with existing values
        withPathMixin(path): { path+: path },
      },
      withMatches(matches): { matches: if std.isArray(v=matches) then matches else [matches] },
      // **Note:** This function appends passed data to existing values
      withMatchesMixin(matches): { matches+: if std.isArray(v=matches) then matches else [matches] },
    },
    // Additional annotations to add to the HTTPRoute
    withAnnotations(annotations): { httpRoute+: { annotations: annotations } },
    // Additional annotations to add to the HTTPRoute
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { httpRoute+: { annotations+: annotations } },
    // Enable/disable the Gateway API HTTPRoute
    //
    // Default: `false`
    withEnabled(enabled): { httpRoute+: { enabled: enabled } },
    // Additional labels to add to the HTTPRoute
    withExtraLabels(extraLabels): { httpRoute+: { extraLabels: extraLabels } },
    // Additional labels to add to the HTTPRoute
    //
    // **Note:** This function merges passed data with existing values
    withExtraLabelsMixin(extraLabels): { httpRoute+: { extraLabels+: extraLabels } },
    // Hostnames this HTTPRoute should match
    withHostnames(hostnames): { httpRoute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    // Hostnames this HTTPRoute should match
    //
    // **Note:** This function appends passed data to existing values
    withHostnamesMixin(hostnames): { httpRoute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    // Gateways this HTTPRoute should be attached to
    withParentRefs(parentRefs): { httpRoute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
    // Gateways this HTTPRoute should be attached to
    //
    // **Note:** This function appends passed data to existing values
    withParentRefsMixin(parentRefs): { httpRoute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
    // HTTPRoute rules. If a rule specifies no backendRefs, the Uptime-Kuma Service is used as the backend automatically. Additional rule fields such as filters or timeouts are passed through as-is.
    withRules(rules): { httpRoute+: { rules: if std.isArray(v=rules) then rules else [rules] } },
    // HTTPRoute rules. If a rule specifies no backendRefs, the Uptime-Kuma Service is used as the backend automatically. Additional rule fields such as filters or timeouts are passed through as-is.
    //
    // **Note:** This function appends passed data to existing values
    withRulesMixin(rules): { httpRoute+: { rules+: if std.isArray(v=rules) then rules else [rules] } },
  },
  image: {
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Default: `"louislam/uptime-kuma"`
    withRepository(repository): { image+: { repository: repository } },
    // Default: `"2.5.0"`
    withTag(tag): { image+: { tag: tag } },
  },
  ingress: {
    annotations: {
      // Default: `"3600"`
      withNginxIngressKubernetesIoProxyReadTimeout(nginxIngressKubernetesIoProxyReadTimeout): { ingress+: { annotations+: { 'nginx.ingress.kubernetes.io/proxy-read-timeout': nginxIngressKubernetesIoProxyReadTimeout } } },
      // Default: `"3600"`
      withNginxIngressKubernetesIoProxySendTimeout(nginxIngressKubernetesIoProxySendTimeout): { ingress+: { annotations+: { 'nginx.ingress.kubernetes.io/proxy-send-timeout': nginxIngressKubernetesIoProxySendTimeout } } },
      // Default: `"location / {\n  proxy_set_header Upgrade $http_upgrade;\n  proxy_http_version 1.1;\n  proxy_set_header X-Forwarded-Host...`
      withNginxIngressKubernetesIoServerSnippets(nginxIngressKubernetesIoServerSnippets): { ingress+: { annotations+: { 'nginx.ingress.kubernetes.io/server-snippets': nginxIngressKubernetesIoServerSnippets } } },
    },
    // Helpers to construct a single item of `hosts`.
    hosts: {
      // Transforms each element using the function f.
      mapPaths(f): { paths: std.map(f, super.paths) },
      // Helpers to construct a single item of `paths`.
      paths: {
        // Default: `"/"`
        withPath(path): { path: path },
        // Default: `"ImplementationSpecific"`
        withPathType(pathType): { pathType: pathType },
      },
      // Default: `"chart-example.local"`
      withHost(host): { host: host },
      withPaths(paths): { paths: if std.isArray(v=paths) then paths else [paths] },
      // **Note:** This function appends passed data to existing values
      withPathsMixin(paths): { paths+: if std.isArray(v=paths) then paths else [paths] },
    },
    // Transforms each element using the function f.
    mapHosts(f): { ingress+: { hosts: std.map(f, super.hosts) } },
    // Transforms each element using the function f.
    mapTls(f): { ingress+: { tls: std.map(f, super.tls) } },
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    // Default: `false`
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    withExtraLabels(extraLabels): { ingress+: { extraLabels: extraLabels } },
    // **Note:** This function merges passed data with existing values
    withExtraLabelsMixin(extraLabels): { ingress+: { extraLabels+: extraLabels } },
    withHosts(hosts): { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } },
    // **Note:** This function appends passed data to existing values
    withHostsMixin(hosts): { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } },
    withTls(tls): { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } },
    // **Note:** This function appends passed data to existing values
    withTlsMixin(tls): { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } },
  },
  livenessProbe: {
    exec: {
      // Transforms each element using the function f.
      mapCommand(f): { livenessProbe+: { exec+: { command: std.map(f, super.command) } } },
      withCommand(command): { livenessProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } },
      // **Note:** This function appends passed data to existing values
      withCommandMixin(command): { livenessProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } },
    },
    // Default: `true`
    withEnabled(enabled): { livenessProbe+: { enabled: enabled } },
    withExec(exec): { livenessProbe+: { exec: exec } },
    // **Note:** This function merges passed data with existing values
    withExecMixin(exec): { livenessProbe+: { exec+: exec } },
    // Default: `3`
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    // Default: `180`
    withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
    // Default: `1`
    withSuccessThreshold(successThreshold): { livenessProbe+: { successThreshold: successThreshold } },
    // Default: `2`
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Transforms each element using the function f.
  mapAdditionalVolumeMounts(f): { additionalVolumeMounts: std.map(f, super.additionalVolumeMounts) },
  // Transforms each element using the function f.
  mapAdditionalVolumes(f): { additionalVolumes: std.map(f, super.additionalVolumes) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms each element using the function f.
  mapPodEnv(f): { podEnv: std.map(f, super.podEnv) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Create a NetworkPolicy
  networkPolicy: {
    // Allow incoming connections only from specific Pods When set to true, the geoserver will accept connections from any source. When false, only Pods with the label {{ include "geoserver.fullname" . }}-client=true will have network access
    //
    // Default: `true`
    withAllowExternal(allowExternal): { networkPolicy+: { allowExternal: allowExternal } },
    // Enable/disable Egress policy type
    //
    // Default: `true`
    withEgress(egress): { networkPolicy+: { egress: egress } },
    // Enable/disable Network Policy
    //
    // Default: `false`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
    // Enable/disable Ingress policy type
    //
    // Default: `true`
    withIngress(ingress): { networkPolicy+: { ingress: ingress } },
    // Selects particular namespaces for which all Pods are allowed as ingress sources
    withNamespaceSelector(namespaceSelector): { networkPolicy+: { namespaceSelector: namespaceSelector } },
    // Selects particular namespaces for which all Pods are allowed as ingress sources
    //
    // **Note:** This function merges passed data with existing values
    withNamespaceSelectorMixin(namespaceSelector): { networkPolicy+: { namespaceSelector+: namespaceSelector } },
  },
  readinessProbe: {
    exec: {
      // Transforms each element using the function f.
      mapCommand(f): { readinessProbe+: { exec+: { command: std.map(f, super.command) } } },
      withCommand(command): { readinessProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } },
      // **Note:** This function appends passed data to existing values
      withCommandMixin(command): { readinessProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } },
    },
    httpGet: {
      // Transforms each element using the function f.
      mapHttpHeaders(f): { readinessProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } },
      withHttpHeaders(httpHeaders): { readinessProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
      // **Note:** This function appends passed data to existing values
      withHttpHeadersMixin(httpHeaders): { readinessProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
      // Default: `"/"`
      withPath(path): { readinessProbe+: { httpGet+: { path: path } } },
      // Default: `3001`
      withPort(port): { readinessProbe+: { httpGet+: { port: port } } },
      // Default: `"HTTP"`
      withScheme(scheme): { readinessProbe+: { httpGet+: { scheme: scheme } } },
    },
    // Default: `true`
    withEnabled(enabled): { readinessProbe+: { enabled: enabled } },
    withExec(exec): { readinessProbe+: { exec: exec } },
    // **Note:** This function merges passed data with existing values
    withExecMixin(exec): { readinessProbe+: { exec+: exec } },
    // Default: `3`
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { readinessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { readinessProbe+: { httpGet+: httpGet } },
    // Default: `10`
    withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
    // Default: `1`
    withSuccessThreshold(successThreshold): { readinessProbe+: { successThreshold: successThreshold } },
    // Default: `1`
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  service: {
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    withNodePort(nodePort): { service+: { nodePort: nodePort } },
    // Default: `3001`
    withPort(port): { service+: { port: port } },
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Default: `false`
    withCreate(create): { serviceAccount+: { create: create } },
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  serviceMonitor: {
    // Transforms each element using the function f.
    mapMetricRelabelings(f): { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } },
    // Transforms each element using the function f.
    mapRelabelings(f): { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } },
    // Additional labels to add to the ServiceMonitor
    withAdditionalLabels(additionalLabels): { serviceMonitor+: { additionalLabels: additionalLabels } },
    // Additional labels to add to the ServiceMonitor
    //
    // **Note:** This function merges passed data with existing values
    withAdditionalLabelsMixin(additionalLabels): { serviceMonitor+: { additionalLabels+: additionalLabels } },
    // Additional annotations to add to the ServiceMonitor
    withAnnotations(annotations): { serviceMonitor+: { annotations: annotations } },
    // Additional annotations to add to the ServiceMonitor
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceMonitor+: { annotations+: annotations } },
    // Default: `false`
    withEnabled(enabled): { serviceMonitor+: { enabled: enabled } },
    // Scrape interval. If not set, the Prometheus default scrape interval is used.
    //
    // Default: `"60s"`
    withInterval(interval): { serviceMonitor+: { interval: interval } },
    // Prometheus [MetricRelabelConfigs] to apply to samples before ingestion
    withMetricRelabelings(metricRelabelings): { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } },
    // Prometheus [MetricRelabelConfigs] to apply to samples before ingestion
    //
    // **Note:** This function appends passed data to existing values
    withMetricRelabelingsMixin(metricRelabelings): { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } },
    // Namespace where the ServiceMonitor resource should be created, default is the same as the release namespace
    withNamespace(namespace): { serviceMonitor+: { namespace: namespace } },
    // Prometheus [RelabelConfigs] to apply to samples before scraping
    withRelabelings(relabelings): { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } },
    // Prometheus [RelabelConfigs] to apply to samples before scraping
    //
    // **Note:** This function appends passed data to existing values
    withRelabelingsMixin(relabelings): { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } },
    // Scheme to use when scraping, e.g. http (default) or https.
    withScheme(scheme): { serviceMonitor+: { scheme: scheme } },
    // Timeout if metrics can't be retrieved in given time interval
    //
    // Default: `"10s"`
    withScrapeTimeout(scrapeTimeout): { serviceMonitor+: { scrapeTimeout: scrapeTimeout } },
    // Prometheus ServiceMonitor selector, only select Prometheus's with these labels (if not set, select any Prometheus)
    withSelector(selector): { serviceMonitor+: { selector: selector } },
    // Prometheus ServiceMonitor selector, only select Prometheus's with these labels (if not set, select any Prometheus)
    //
    // **Note:** This function merges passed data with existing values
    withSelectorMixin(selector): { serviceMonitor+: { selector+: selector } },
    // TLS configuration to use when scraping, only applicable for scheme https.
    withTlsConfig(tlsConfig): { serviceMonitor+: { tlsConfig: tlsConfig } },
    // TLS configuration to use when scraping, only applicable for scheme https.
    //
    // **Note:** This function merges passed data with existing values
    withTlsConfigMixin(tlsConfig): { serviceMonitor+: { tlsConfig+: tlsConfig } },
  },
  strategy: {
    // Default: `"RollingUpdate"`
    withType(type): { strategy+: { type: type } },
  },
  volume: {
    // Default: `"ReadWriteOnce"`
    withAccessMode(accessMode): { volume+: { accessMode: accessMode } },
    // Default: `true`
    withEnabled(enabled): { volume+: { enabled: enabled } },
    // Default: `""`
    withExistingClaim(existingClaim): { volume+: { existingClaim: existingClaim } },
    // Default: `"4Gi"`
    withSize(size): { volume+: { size: size } },
    // Default: `""`
    withStorageClassName(storageClassName): { volume+: { storageClassName: storageClassName } },
  },
  // A list of additional volumeMounts to be added to the pod
  withAdditionalVolumeMounts(additionalVolumeMounts): { additionalVolumeMounts: if std.isArray(v=additionalVolumeMounts) then additionalVolumeMounts else [additionalVolumeMounts] },
  // A list of additional volumeMounts to be added to the pod
  //
  // **Note:** This function appends passed data to existing values
  withAdditionalVolumeMountsMixin(additionalVolumeMounts): { additionalVolumeMounts+: if std.isArray(v=additionalVolumeMounts) then additionalVolumeMounts else [additionalVolumeMounts] },
  // A list of additional volumes to be added to the pod
  withAdditionalVolumes(additionalVolumes): { additionalVolumes: if std.isArray(v=additionalVolumes) then additionalVolumes else [additionalVolumes] },
  // A list of additional volumes to be added to the pod
  //
  // **Note:** This function appends passed data to existing values
  withAdditionalVolumesMixin(additionalVolumes): { additionalVolumes+: if std.isArray(v=additionalVolumes) then additionalVolumes else [additionalVolumes] },
  withAffinity(affinity): { affinity: affinity },
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // Use this option to set custom DNS configurations to the created deployment
  withDnsConfig(dnsConfig): { dnsConfig: dnsConfig },
  // Use this option to set custom DNS configurations to the created deployment
  //
  // **Note:** This function merges passed data with existing values
  withDnsConfigMixin(dnsConfig): { dnsConfig+: dnsConfig },
  // Use this option to set a custom DNS policy to the created deployment
  //
  // Default: `""`
  withDnsPolicy(dnsPolicy): { dnsPolicy: dnsPolicy },
  withExternalDatabase(externalDatabase): { externalDatabase: externalDatabase },
  // **Note:** This function merges passed data with existing values
  withExternalDatabaseMixin(externalDatabase): { externalDatabase+: externalDatabase },
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  // Gateway API HTTPRoute configuration, can be used instead of the Ingress. Requires the Gateway API CRDs to be installed in the cluster. ref: https://gateway-api.sigs.k8s.io/api-types/httproute/
  withHttpRoute(httpRoute): { httpRoute: httpRoute },
  // Gateway API HTTPRoute configuration, can be used instead of the Ingress. Requires the Gateway API CRDs to be installed in the cluster. ref: https://gateway-api.sigs.k8s.io/api-types/httproute/
  //
  // **Note:** This function merges passed data with existing values
  withHttpRouteMixin(httpRoute): { httpRoute+: httpRoute },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  withIngress(ingress): { ingress: ingress },
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // A custom namespace to override the default namespace for the deployed resources.
  //
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  // Create a NetworkPolicy
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // Create a NetworkPolicy
  //
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  withPodEnv(podEnv): { podEnv: if std.isArray(v=podEnv) then podEnv else [podEnv] },
  // **Note:** This function appends passed data to existing values
  withPodEnvMixin(podEnv): { podEnv+: if std.isArray(v=podEnv) then podEnv else [podEnv] },
  withPodLabels(podLabels): { podLabels: podLabels },
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  // Use this option to set custom PriorityClass to the created deployment ref: https://kubernetes.io/docs/concepts/scheduling-eviction/pod-priority-preemption/#priorityclass
  //
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  withResources(resources): { resources: resources },
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  withSecurityContext(securityContext): { securityContext: securityContext },
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withServiceMonitor(serviceMonitor): { serviceMonitor: serviceMonitor },
  // **Note:** This function merges passed data with existing values
  withServiceMonitorMixin(serviceMonitor): { serviceMonitor+: serviceMonitor },
  withStrategy(strategy): { strategy: strategy },
  // **Note:** This function merges passed data with existing values
  withStrategyMixin(strategy): { strategy+: strategy },
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Default: `true`
  withUseDeploy(useDeploy): { useDeploy: useDeploy },
  withVolume(volume): { volume: volume },
  // **Note:** This function merges passed data with existing values
  withVolumeMixin(volume): { volume+: volume },
}
