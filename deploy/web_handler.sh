#!/usr/bin/env bash
set -euo >/dev/null 2>&1

deploy_web() {
    render_config_template "${WEB_DEPLOYMENT_TEMPLATE_FILE}" "${WEB_DEPLOYMENT_FILE}" "DEPLOY_VARS"
    exec_cmd kubectl apply -f ${WEB_DEPLOYMENT_FILE}
    wait_k8s_resource_ready "deployment" "${DEPLOY_VARS["WEB_NAME"]}"
}

uninstall_web() {
    delete_k8s_resource "deployment" "${DEPLOY_VARS["WEB_NAME"]}"
}