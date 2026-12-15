Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0101D606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FiMkWxre
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdXsk-0000E4-LQ; Tue, 15 Dec 2026 14:08:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrS-0007lE-Oc
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:55 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrM-0003pi-7M
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:53 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso10367415e9.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797361606; x=1797966406; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UpVJAKenWlAGg51yxWyhQdoRImSd9AWKxDSnlwWvFzA=;
 b=FiMkWxreWuFD1cCiN4aqlUkaBqqCmd/K2vgaj5hG7p19BBR4wnVz596CrQYPTPGdAJ
 7VbCHb3p4GbLHgrG+23UPmZTBKiEs+NlCYJL3noggepQdVtD52x1ArdvZn+X2hEN1vCd
 ymIbAcSQZpvg4k83o3c5QmmkaAMsWedTOqHYLtMFyIZY4GOoKeJJFDrLA4fIozIT1Xlq
 RgXI0jc3npV6wPo1FgJRpsyyKMnu/V3Rw9WgewtFYuNp5Z7aUg+Qp8XdZhgniuSWwDsM
 Ep4nxbswDitC/vT/ptq7XwTe6vXX9MhegpabsxUzQHqrbuF9Yd87tMzbh0fN/jYekfJY
 xGNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361606; x=1797966406;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UpVJAKenWlAGg51yxWyhQdoRImSd9AWKxDSnlwWvFzA=;
 b=yDirVSxAG4vN0GTylVVIR0L/MNVNtIu0/yMspnbdtNeW9aGBBi0lRaZd/ATL7XUBx8
 NZbIZ4sc8PxEBjvzvU4gVP37C6W48QfTvpsOA352aIcotivl9JzaWEiwhx5vwDJ3P18h
 V1Qf4cj8ECVIsySDM0g+hbujoJEawp6Hd98RBH/IOExQymvbcaADAV4uLf7xD++ODcUw
 /kJ9wpoFH3eP+u4c87mIOv70gIPfHhc0daVlmi6zjda7TG+ot89WHM1R6mKGqTjZ+QNY
 EYwKpPqR/DuR31n5GknuAF2eVgKnrc7a49Z+O2Qe6MKmO0Pi1vukru0/21xhoWf5DmwD
 oYOQ==
X-Gm-Message-State: AB4q+uFcLxB8TpCZhQBjKOiyJvBSkLxQlv1chxUDjs2QSBJCBtFEs/Ck
 ZRIp28FsQcaFRzitqI7zBt4VYfXpsPYA/xh8L+Fa03V7ruLnmfMi4idqjxPVZffhUd6tnHuUPMX
 vUJwIk0o=
X-Gm-Gg: AZFdTZcxrkAdYnA2qScmQkq3JT5HgvBx/Cmx4dNIl84R/hdIRIlwNp0Az+t4OBYzo1/
 n816vxP2tM1k8WWdj43Sf93y8ngh+q4qnDvgPM5WsskPfzQlDOk/ZbAPswx3kK/1aTwIb0XsY+T
 18Y+b+rPgtFG6YQKB/6JmygVMk9LMojknj+1vRgCAc6tUS72+YqUF2HZ49S7jcRyZ/h1d8EK7ew
 LiY3mRFFYDvPpwqtZT62jCGzJx7s5+TgizDd/ru5VObvO+y/MIo5+QVsVKV2l8bNNFgRszPRum6
 gJCnrIPYi/DzUpkcpxeCmLPnjO/k4+4aqyPMQjLBbeOt1XnefIGe19hKzOuh0h4pMBYLcVeZhp0
 1c8SDaYZIMbiobdy+6x7ExGNdCCimT4p63AXtoata5NjeM0npXxhSiBvdEVcTXdL5Y317xlkMWB
 xjnrEy9kakq6UpIHy2pL7vmx+JPMoOYIzj3ToVOnbkG5ucj6CHh4LWg9BZ5+cP0Y6iQ6Ua+NSBB
 6TIaUthWpml2zm4w56vRq9AzIIvzxkb5ksE/VfKK7McIjEuoO6jL6TGq/uA4IieFnQHIu1mhu77
 jfV4u7aQtmg9E12U1EkP5JdHgRSliehxKC7jcD7TpbdlGVkcnsuVY0JwXh795M0jNh6VehHN4gH
 G8ad+j/LqZ6CFn3aDe0adf/Tzny/zEitxjRHYALI5S5RTtBFURe31VhU=
X-Received: by 2002:a05:600c:1990:b0:4bc:1355:47d9 with SMTP id
 5b1f17b1804b1-4bd92d32497mr3499165e9.26.1797361606331; 
 Tue, 15 Dec 2026 11:06:46 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm284841f8f.41.2026.12.15.11.06.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:06:45 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH 14/15] hw/pci: Guard PCI control with
 pci_bridge_engaged_in_io()
Date: Tue, 15 Dec 2026 19:06:26 +0000
Message-ID: <20261215190627.3850482-15-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215190627.3850482-1-peter.maydell@linaro.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x331.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The functions pci_bridge_write_config() and
pcie_cap_slot_write_config() can both result in calling back into a
PCI device: the first one via doing a bus reset on the downstream PCI
bus, which calls into device reset methods, and the second via doing
a hot-unplug, which calls into the device unrealize method.

If a malicious guest sets up a PCI device to do this (for example by
programming it to DMA to the PCIe root port control registers for
itself, or by setting up the MSI interrupt to be written there) then
this causes the device's code to be re-entered unexpectedly.
Depending on the device this might cause QEMU to crash, to access
memory that has already been freed, or otherwise misbehave.

None of this should be possible for a real hardware PCI device,
because in real hardware PCI bus memory transactions can't see the
PCI controller's own registers.  In QEMU this can happen because of
deficiencies in how we model the PCI address space.  Check for it in
all the places which call either pci_bridge_write_config() or
pcie_cap_slot_write_config() using the pci_bridge_engaged_in_io()
function, and ignore the write if it is from a device downstream of
the bridge.

Cc: qemu-stable@nongnu.org
Fixes: CVE-2026-144214
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4895
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5077
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5078
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4889
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/pci-bridge/cxl_downstream.c           |  3 +++
 hw/pci-bridge/cxl_root_port.c            |  8 ++++++--
 hw/pci-bridge/cxl_upstream.c             |  3 +++
 hw/pci-bridge/gen_pcie_downstream_port.c |  3 +++
 hw/pci-bridge/gen_pcie_upstream_port.c   |  3 +++
 hw/pci-bridge/i82801b11.c                | 12 +++++++++++-
 hw/pci-bridge/pci_bridge_dev.c           |  3 +++
 hw/pci-bridge/pcie_pci_bridge.c          |  3 +++
 hw/pci-bridge/pcie_root_port.c           |  9 +++++++--
 hw/pci-bridge/simba.c                    | 11 ++++++++++-
 hw/pci-bridge/xio3130_downstream.c       |  3 +++
 hw/pci-bridge/xio3130_upstream.c         |  3 +++
 hw/pci-host/designware.c                 |  4 ++++
 13 files changed, 62 insertions(+), 6 deletions(-)

diff --git a/hw/pci-bridge/cxl_downstream.c b/hw/pci-bridge/cxl_downstream.c
index ec450d1aa09..6eea552d08c 100644
--- a/hw/pci-bridge/cxl_downstream.c
+++ b/hw/pci-bridge/cxl_downstream.c
@@ -75,6 +75,9 @@ static void cxl_dsp_config_write(PCIDevice *d, uint32_t address,
 {
     uint16_t slt_ctl, slt_sta;
 
+    if (pci_bridge_engaged_in_io(d)) {
+        return;
+    }
     pcie_cap_slot_get(d, &slt_ctl, &slt_sta);
     pci_bridge_write_config(d, address, val, len);
     pcie_cap_flr_write_config(d, address, val, len);
diff --git a/hw/pci-bridge/cxl_root_port.c b/hw/pci-bridge/cxl_root_port.c
index e2093ac39ee..b6005b461b1 100644
--- a/hw/pci-bridge/cxl_root_port.c
+++ b/hw/pci-bridge/cxl_root_port.c
@@ -251,9 +251,13 @@ static void cxl_rp_write_config(PCIDevice *d, uint32_t address, uint32_t val,
                                 int len)
 {
     uint16_t slt_ctl, slt_sta;
-    uint32_t root_cmd =
-        pci_get_long(d->config + d->exp.aer_cap + PCI_ERR_ROOT_COMMAND);
+    uint32_t root_cmd;
 
+    if (pci_bridge_engaged_in_io(d)) {
+        return;
+    }
+
+    root_cmd = pci_get_long(d->config + d->exp.aer_cap + PCI_ERR_ROOT_COMMAND);
     pcie_cap_slot_get(d, &slt_ctl, &slt_sta);
     pci_bridge_write_config(d, address, val, len);
     cxl_rp_aer_vector_update(d);
diff --git a/hw/pci-bridge/cxl_upstream.c b/hw/pci-bridge/cxl_upstream.c
index 69773ff1638..903d8872c8c 100644
--- a/hw/pci-bridge/cxl_upstream.c
+++ b/hw/pci-bridge/cxl_upstream.c
@@ -64,6 +64,9 @@ static void cxl_usp_write_config(PCIDevice *d, uint32_t address,
 {
     CXLUpstreamPort *usp = CXL_USP(d);
 
+    if (pci_bridge_engaged_in_io(d)) {
+        return;
+    }
     pcie_doe_write_config(&usp->doe_cdat, address, val, len);
     pci_bridge_write_config(d, address, val, len);
     pcie_cap_flr_write_config(d, address, val, len);
diff --git a/hw/pci-bridge/gen_pcie_downstream_port.c b/hw/pci-bridge/gen_pcie_downstream_port.c
index 3084a208a85..b53edfa3f32 100644
--- a/hw/pci-bridge/gen_pcie_downstream_port.c
+++ b/hw/pci-bridge/gen_pcie_downstream_port.c
@@ -62,6 +62,9 @@ static void gen_downstream_write_config(PCIDevice *d, uint32_t address,
 {
     uint16_t slt_ctl, slt_sta;
 
+    if (pci_bridge_engaged_in_io(d)) {
+        return;
+    }
     pcie_cap_slot_get(d, &slt_ctl, &slt_sta);
     pci_bridge_write_config(d, address, val, len);
     pcie_cap_flr_write_config(d, address, val, len);
diff --git a/hw/pci-bridge/gen_pcie_upstream_port.c b/hw/pci-bridge/gen_pcie_upstream_port.c
index da3e9e2d637..36b1bf18a31 100644
--- a/hw/pci-bridge/gen_pcie_upstream_port.c
+++ b/hw/pci-bridge/gen_pcie_upstream_port.c
@@ -60,6 +60,9 @@ static void gen_upstream_interrupts_uninit(PCIDevice *d)
 static void gen_upstream_write_config(PCIDevice *d, uint32_t address,
                                       uint32_t val, int len)
 {
+    if (pci_bridge_engaged_in_io(d)) {
+        return;
+    }
     pci_bridge_write_config(d, address, val, len);
     pcie_cap_flr_write_config(d, address, val, len);
     pcie_aer_write_config(d, address, val, len);
diff --git a/hw/pci-bridge/i82801b11.c b/hw/pci-bridge/i82801b11.c
index f702b20bcd5..1ce3845517e 100644
--- a/hw/pci-bridge/i82801b11.c
+++ b/hw/pci-bridge/i82801b11.c
@@ -78,6 +78,16 @@ err_bridge:
     pci_bridge_exitfn(d);
 }
 
+static void i82801b11_bridge_write_config(PCIDevice *d, uint32_t address,
+                                          uint32_t val, int len)
+{
+    if (pci_bridge_engaged_in_io(d)) {
+        return;
+    }
+
+    pci_bridge_write_config(d, address, val, len);
+}
+
 static const VMStateDescription i82801b11_bridge_dev_vmstate = {
     .name = "i82801b11_bridge",
     .priority = MIG_PRI_PCI_BUS,
@@ -96,7 +106,7 @@ static void i82801b11_bridge_class_init(ObjectClass *klass, const void *data)
     k->device_id = PCI_DEVICE_ID_INTEL_82801BA_11;
     k->revision = ICH9_D2P_A2_REVISION;
     k->realize = i82801b11_bridge_realize;
-    k->config_write = pci_bridge_write_config;
+    k->config_write = i82801b11_bridge_write_config;
     dc->vmsd = &i82801b11_bridge_dev_vmstate;
     device_class_set_legacy_reset(dc, pci_bridge_reset);
     set_bit(DEVICE_CATEGORY_BRIDGE, dc->categories);
diff --git a/hw/pci-bridge/pci_bridge_dev.c b/hw/pci-bridge/pci_bridge_dev.c
index 86e8daaa068..f037fb028d5 100644
--- a/hw/pci-bridge/pci_bridge_dev.c
+++ b/hw/pci-bridge/pci_bridge_dev.c
@@ -149,6 +149,9 @@ static void pci_bridge_dev_instance_finalize(Object *obj)
 static void pci_bridge_dev_write_config(PCIDevice *d,
                                         uint32_t address, uint32_t val, int len)
 {
+    if (pci_bridge_engaged_in_io(d)) {
+        return;
+    }
     pci_bridge_write_config(d, address, val, len);
     if (msi_present(d)) {
         msi_write_config(d, address, val, len);
diff --git a/hw/pci-bridge/pcie_pci_bridge.c b/hw/pci-bridge/pcie_pci_bridge.c
index 03b6b1c0f54..aa21c661785 100644
--- a/hw/pci-bridge/pcie_pci_bridge.c
+++ b/hw/pci-bridge/pcie_pci_bridge.c
@@ -116,6 +116,9 @@ static void pcie_pci_bridge_reset(DeviceState *qdev)
 static void pcie_pci_bridge_write_config(PCIDevice *d,
         uint32_t address, uint32_t val, int len)
 {
+    if (pci_bridge_engaged_in_io(d)) {
+        return;
+    }
     pci_bridge_write_config(d, address, val, len);
     if (msi_present(d)) {
         msi_write_config(d, address, val, len);
diff --git a/hw/pci-bridge/pcie_root_port.c b/hw/pci-bridge/pcie_root_port.c
index 7c3e78010b4..5f779b3a9fa 100644
--- a/hw/pci-bridge/pcie_root_port.c
+++ b/hw/pci-bridge/pcie_root_port.c
@@ -30,10 +30,15 @@ static void rp_aer_vector_update(PCIDevice *d)
 static void rp_write_config(PCIDevice *d, uint32_t address,
                             uint32_t val, int len)
 {
-    uint32_t root_cmd =
-        pci_get_long(d->config + d->exp.aer_cap + PCI_ERR_ROOT_COMMAND);
+    uint32_t root_cmd;
     uint16_t slt_ctl, slt_sta;
 
+    if (pci_bridge_engaged_in_io(d)) {
+        return;
+    }
+
+    root_cmd = pci_get_long(d->config + d->exp.aer_cap + PCI_ERR_ROOT_COMMAND);
+
     pcie_cap_slot_get(d, &slt_ctl, &slt_sta);
 
     pci_bridge_write_config(d, address, val, len);
diff --git a/hw/pci-bridge/simba.c b/hw/pci-bridge/simba.c
index bbae594e119..923e8042022 100644
--- a/hw/pci-bridge/simba.c
+++ b/hw/pci-bridge/simba.c
@@ -36,6 +36,15 @@
  * APB: "Advanced PCI Bridge (APB) User's Manual",
  * http://www.sun.com/processors/manuals/805-1251.pdf
  */
+static void simba_bridge_write_config(PCIDevice *d, uint32_t address,
+                                      uint32_t val, int len)
+{
+    if (pci_bridge_engaged_in_io(d)) {
+        return;
+    }
+
+    pci_bridge_write_config(d, address, val, len);
+}
 
 static void simba_pci_bridge_realize(PCIDevice *dev, Error **errp)
 {
@@ -76,7 +85,7 @@ static void simba_pci_bridge_class_init(ObjectClass *klass, const void *data)
     k->vendor_id = PCI_VENDOR_ID_SUN;
     k->device_id = PCI_DEVICE_ID_SUN_SIMBA;
     k->revision = 0x11;
-    k->config_write = pci_bridge_write_config;
+    k->config_write = simba_bridge_write_config;
     set_bit(DEVICE_CATEGORY_BRIDGE, dc->categories);
     device_class_set_legacy_reset(dc, pci_bridge_reset);
     dc->vmsd = &vmstate_pci_device;
diff --git a/hw/pci-bridge/xio3130_downstream.c b/hw/pci-bridge/xio3130_downstream.c
index ded948ebd0f..3b1d377e2c9 100644
--- a/hw/pci-bridge/xio3130_downstream.c
+++ b/hw/pci-bridge/xio3130_downstream.c
@@ -46,6 +46,9 @@ static void xio3130_downstream_write_config(PCIDevice *d, uint32_t address,
 {
     uint16_t slt_ctl, slt_sta;
 
+    if (pci_bridge_engaged_in_io(d)) {
+        return;
+    }
     pcie_cap_slot_get(d, &slt_ctl, &slt_sta);
     pci_bridge_write_config(d, address, val, len);
     pcie_cap_flr_write_config(d, address, val, len);
diff --git a/hw/pci-bridge/xio3130_upstream.c b/hw/pci-bridge/xio3130_upstream.c
index 9d58105f8bd..ea27dbccd94 100644
--- a/hw/pci-bridge/xio3130_upstream.c
+++ b/hw/pci-bridge/xio3130_upstream.c
@@ -41,6 +41,9 @@
 static void xio3130_upstream_write_config(PCIDevice *d, uint32_t address,
                                           uint32_t val, int len)
 {
+    if (pci_bridge_engaged_in_io(d)) {
+        return;
+    }
     pci_bridge_write_config(d, address, val, len);
     pcie_cap_flr_write_config(d, address, val, len);
     pcie_aer_write_config(d, address, val, len);
diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index 00c9449c4d2..bcaf6898960 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -309,6 +309,10 @@ static void designware_pcie_root_config_write(PCIDevice *d, uint32_t address,
     DesignwarePCIEViewport *viewport =
         designware_pcie_root_get_current_viewport(root);
 
+    if (pci_bridge_engaged_in_io(d)) {
+        return;
+    }
+
     switch (address) {
     case DESIGNWARE_PCIE_PORT_LINK_CONTROL:
     case DESIGNWARE_PCIE_LINK_WIDTH_SPEED_CONTROL:
-- 
2.43.0


