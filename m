Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E99606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QA628C6D
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbFpH-00026R-RV; Wed, 09 Dec 2026 06:27:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aagbaria@redhat.com>)
 id 1xbFpF-00026I-NK
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 06:27:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aagbaria@redhat.com>)
 id 1xbFpD-0007id-B4
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 06:27:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796815627;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=Fyb8NRIcYY99fRYgsCZ3koGfu6J1mLmMzwOUa/jNPeA=;
 b=QA628C6DDljfXYIWD666xKkwNIlYq7i5UmBfH4Wc1bstw6hysdZ+Ph/OCnpQ76fzsLNJHA
 nS8kVrcqK8ylVhRIS4VJX+DhTAd3KIyxr3BFnDb2UiVXKc+ZtehGp5m1g4YvLud7SAFSOG
 J/Kn9G7INYS8NYHrAtY488Bx9/gHhOY=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-508-3QvRb-NPP-SICDDhQ9Xy0Q-1; Wed,
 9 Dec 2026 11:25:42 +0000
X-MC-Unique: 3QvRb-NPP-SICDDhQ9Xy0Q-1
X-Mimecast-MFC-AGG-ID: 3QvRb-NPP-SICDDhQ9Xy0Q_1796815541
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7AE3B1993106; Wed,  9 Dec 2026 11:25:41 +0000 (UTC)
Received: from aagbaria-thinkpadt14gen6.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A01B8B9A; Wed,  9 Dec 2026 11:25:39 +0000 (UTC)
From: Abed Agbaria <aagbaria@redhat.com>
To: qemu-devel@nongnu.org
Cc: kkostiuk@redhat.com, michael.roth@amd.com,
 Abed Agbaria <aagbaria@redhat.com>
Subject: [PATCH] qga/vss: auto-recover VSS provider at startup
Date: Wed,  9 Dec 2026 13:25:33 +0200
Message-ID: <20261209112533.269902-1-aagbaria@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.133.124; envelope-from=aagbaria@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QGAProviderCheckAndRecover(), called from vss_init(), inspects the
COM+ application and its SCM service at agent startup.  If either is
missing it calls COMRegister() to recreate both.

At boot the Windows Service Control Manager holds an internal lock
while other services start.  COMRegister() calls
CreateServiceForApplication() which fails with
ERROR_SERVICE_DATABASE_LOCKED (0x8007041f) in that window.  A
synchronous retry cannot wait long enough without blocking the agent.

Handle this with a GLib timer: when the initial COMRegister() fails
with the SCM-locked error, schedule a 5-second repeating callback
(up to 12 retries / 60 s).  The callback re-invokes
QGAProviderCheckAndRecover(); once the lock clears, COMRegister()
succeeds and the timer removes itself.  The agent is fully
operational in the meantime — only VSS freeze/thaw is unavailable
until recovery completes.

Also adds QGAProviderSetServiceStartType() so the recovery path can
ensure the provider service is set to manual (demand) start.

Signed-off-by: Abed Agbaria <aagbaria@redhat.com>
---
 qga/vss-win32.c           |  44 +++++++++++
 qga/vss-win32/install.cpp | 153 +++++++++++++++++++++++++++++++++++++-
 qga/vss-win32/qga-vss.def |   1 +
 3 files changed, 197 insertions(+), 1 deletion(-)

diff --git a/qga/vss-win32.c b/qga/vss-win32.c
index b272bfc782..fc852b62a3 100644
--- a/qga/vss-win32.c
+++ b/qga/vss-win32.c
@@ -19,6 +19,7 @@
 #include "vss-win32/requester.h"
 
 #define QGA_VSS_DLL "qga-vss.dll"
+#define VSS_RECOVERY_MAX_RETRIES 12   /* 12 × 5 s = 60 s max */
 
 static HMODULE provider_lib;
 
@@ -71,6 +72,35 @@ static bool vss_check_os_version(void)
     return false;
 }
 
+static gboolean vss_provider_recover_retry(gpointer data)
+{
+    static int retries;
+
+    if (!provider_lib) {
+        retries = 0;
+        return G_SOURCE_REMOVE;
+    }
+
+    retries++;
+    HRESULT hr = call_vss_provider_func("QGAProviderCheckAndRecover");
+    if (FAILED(hr) && HRESULT_CODE(hr) == ERROR_SERVICE_DATABASE_LOCKED) {
+        if (retries < VSS_RECOVERY_MAX_RETRIES) {
+            g_debug("VSS recovery retry %d/%d: SCM still locked",
+                    retries, VSS_RECOVERY_MAX_RETRIES);
+            return G_SOURCE_CONTINUE;
+        }
+        g_warning("VSS recovery: SCM still locked after %d retries, giving up",
+                  retries);
+    } else if (FAILED(hr)) {
+        g_warning("VSS recovery retry %d: failed with 0x%lx",
+                  retries, (unsigned long)hr);
+    } else {
+        g_debug("VSS recovery succeeded on retry %d", retries);
+    }
+    retries = 0;
+    return G_SOURCE_REMOVE;
+}
+
 /* Load qga-vss.dll */
 bool vss_init(bool init_requester)
 {
@@ -94,6 +124,19 @@ bool vss_init(bool init_requester)
         return false;
     }
 
+    if (init_requester) {
+        HRESULT hr = call_vss_provider_func("QGAProviderCheckAndRecover");
+        if (FAILED(hr)) {
+            if (HRESULT_CODE(hr) == ERROR_SERVICE_DATABASE_LOCKED) {
+                warn_report("VSS recovery deferred: SCM locked at startup, "
+                            "retrying in background");
+                g_timeout_add_seconds(5, vss_provider_recover_retry, NULL);
+            } else {
+                warn_report("VSS recovery attempt failed: 0x%lx", hr);
+            }
+        }
+    }
+
     if (init_requester) {
         HRESULT hr = call_vss_provider_func("requester_init");
         if (FAILED(hr)) {
@@ -169,3 +212,4 @@ void qga_vss_fsfreeze(int *nr_volume, bool freeze,
 
     func(nr_volume, mountpoints, &errset);
 }
+
diff --git a/qga/vss-win32/install.cpp b/qga/vss-win32/install.cpp
index cfafc2d95e..ae36da2db6 100644
--- a/qga/vss-win32/install.cpp
+++ b/qga/vss-win32/install.cpp
@@ -331,6 +331,158 @@ out:
     return hr;
 }
 
+/*
+ * Ensure the VSS provider service is set to manual (demand) start.
+ */
+static HRESULT QGAProviderSetServiceStartType(void)
+{
+    qga_debug_begin;
+
+    HRESULT hr = S_OK;
+    DWORD err;
+    SC_HANDLE service = NULL;
+    LPQUERY_SERVICE_CONFIGA config = NULL;
+    DWORD bufferSize = 0;
+
+    service = QGAProviderOpenService(SERVICE_CHANGE_CONFIG, &err);
+    if (!service) {
+        hr = HRESULT_FROM_WIN32(err);
+        goto out;
+    }
+
+    if (!QueryServiceConfigA(service, NULL, 0, &bufferSize)) {
+        err = GetLastError();
+        if (err != ERROR_INSUFFICIENT_BUFFER) {
+            hr = HRESULT_FROM_WIN32(err);
+            errmsg(err, "Failed to query service configuration");
+            goto out;
+        }
+    }
+
+    config = (LPQUERY_SERVICE_CONFIGA)LocalAlloc(LMEM_FIXED, bufferSize);
+    if (!config) {
+        err = GetLastError();
+        hr = HRESULT_FROM_WIN32(err);
+        errmsg(err, "Failed to allocate memory for service config");
+        goto out;
+    }
+
+    if (!QueryServiceConfigA(service, config, bufferSize, &bufferSize)) {
+        err = GetLastError();
+        hr = HRESULT_FROM_WIN32(err);
+        errmsg(err, "Failed to query service configuration");
+        goto out;
+    }
+
+    if (config->dwStartType == SERVICE_DEMAND_START) {
+        qga_debug("Service is already in manual start mode");
+        goto out;
+    }
+
+    qga_debug("Setting service to manual start mode");
+    if (!ChangeServiceConfigA(service, SERVICE_NO_CHANGE,
+                              SERVICE_DEMAND_START,
+                              SERVICE_NO_CHANGE, NULL, NULL,
+                              NULL, NULL, NULL, NULL, NULL)) {
+        err = GetLastError();
+        hr = HRESULT_FROM_WIN32(err);
+        errmsg(err, "Failed to change service start type");
+        goto out;
+    }
+
+    qga_debug("Service start type updated successfully");
+
+out:
+    if (config) {
+        LocalFree(config);
+    }
+    if (service) {
+        CloseServiceHandle(service);
+    }
+    qga_debug_end;
+    return hr;
+}
+
+STDAPI COMRegister(void);
+
+/*
+ * Check whether the VSS COM+ application and its SCM service
+ * exist. If either is missing, attempt to re-register both
+ * via COMRegister(). Called from vss_init() at startup.
+ */
+STDAPI QGAProviderCheckAndRecover(void);
+STDAPI QGAProviderCheckAndRecover(void)
+{
+    qga_debug_begin;
+
+    HRESULT hr = S_OK;
+    COMInitializer initializer;
+    int count = 0;
+    bool serviceExists = false;
+
+    hr = QGAProviderFind(QGAProviderCount, (void *)&count);
+    if (FAILED(hr)) {
+        qga_debug("Failed to check COM+ provider existence");
+        goto out;
+    }
+
+    serviceExists = QGAProviderServiceExists();
+
+    qga_debug("VSS component check: provider_count=%d, "
+              "service_exists=%d", count, serviceExists);
+
+    if (count && serviceExists) {
+        qga_debug("VSS components are present and correct");
+        goto out;
+    }
+
+    /* COM+ app is gone but the SCM service survives — orphaned */
+    if (!count && serviceExists) {
+        qga_debug("Found orphaned VSS service, removing it");
+        hr = QGAProviderRemoveService();
+        if (FAILED(hr)) {
+            qga_debug("Failed to remove orphaned service: 0x%lx",
+                      (unsigned long)hr);
+            goto out;
+        }
+        serviceExists = false;
+    }
+
+    if (!count) {
+        qga_debug("VSS provider not found, attempting COMRegister");
+        hr = COMRegister();
+        if (FAILED(hr)) {
+            qga_debug("COMRegister failed: 0x%lx",
+                      (unsigned long)hr);
+            goto out;
+        }
+        qga_debug("VSS COM+ provider recreated successfully");
+        serviceExists = QGAProviderServiceExists();
+    }
+
+    if (serviceExists) {
+        hr = QGAProviderSetServiceStartType();
+        if (FAILED(hr)) {
+            qga_debug("Failed to set service start type: 0x%lx",
+                      (unsigned long)hr);
+            /* Not fatal — service may still work */
+        }
+    }
+
+    if (QGAProviderServiceExists()) {
+        qga_debug("VSS recovery completed successfully");
+        hr = S_OK;
+    } else {
+        qga_debug("VSS service unavailable after recovery");
+        hr = E_FAIL;
+    }
+
+out:
+    qga_debug_end;
+    return hr;
+}
+
+
 /* Unregister this module from COM+ Applications Catalog */
 STDAPI COMUnregister(void);
 STDAPI COMUnregister(void)
@@ -348,7 +500,6 @@ out:
 }
 
 /* Register this module to COM+ Applications Catalog */
-STDAPI COMRegister(void);
 STDAPI COMRegister(void)
 {
     qga_debug_begin;
diff --git a/qga/vss-win32/qga-vss.def b/qga/vss-win32/qga-vss.def
index ee97a81427..15da75053b 100644
--- a/qga/vss-win32/qga-vss.def
+++ b/qga/vss-win32/qga-vss.def
@@ -13,3 +13,4 @@ EXPORTS
 	requester_deinit	PRIVATE
 	requester_freeze	PRIVATE
 	requester_thaw		PRIVATE
+	QGAProviderCheckAndRecover	PRIVATE
-- 
2.55.0


