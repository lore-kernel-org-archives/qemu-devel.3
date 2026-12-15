Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF76D606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oJFdIPBJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdXsf-0008Rh-EM; Tue, 15 Dec 2026 14:08:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrS-0007lD-NJ
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:55 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrL-0003p7-Gl
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:51 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so6710435e9.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797361605; x=1797966405; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oZRl702tiv/HmbTJhhM4Rb08cYFivXx+T+TPQappxAs=;
 b=oJFdIPBJxdMq1XwwyGn/+000E/8o5vrYKSylJH6iOAeGEYR9kHQCv1teqV73FFRUsB
 Hf/Tvs7hKHbIkg3lLaJQkORstJvQFjvx9FalfKiXmLF2joCymezWWc/g7VGAgS88Oisu
 dnugfbUFernaTC+9d40n9Np4q0ktDMQSzS4ucD73U+Cm9u00nIMuiNKEHu2pItajL/O2
 ArLcWPwIZBSMJ7IXAS6+MlmsSuejWOUaaQNrK1SNmrU+gZQDabwxX5vmejuFepr885IC
 bsHVC6lYkYVTlA4DeERv17MfWpCr3yE5/8NVGGn7sXZYhj/bDURc3P6GPAuclm6mhG+e
 vezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361605; x=1797966405;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oZRl702tiv/HmbTJhhM4Rb08cYFivXx+T+TPQappxAs=;
 b=sGtsdS+5x/FznOk5seYdCH8BOJXGXPWJfVrS7F/IOafokcrM9olRzZ1S7voC+2cPdU
 TmLJtVbnW5J7nF5rbKqD+7sHQbQ4u+x8NZ4d85iQ3qN7laST9rxJGnu8l+Lix7eeCwZS
 7AwQkaO/Pp3XkeavhGfiWd8Y8etRv2usPUXHMWzbdtnSK0v24wC3/7E4KOrYHS+icmx6
 W3Lg8a8SvD9QwKtW5kYvicI4LYxU0gzbnLhx5j8aeQsrXfiND0Hdbh1VFLgCBwfo57xh
 dD8mPcNmNXCSSHFtHHQ2GmDo2cL1DGyTcQ4HKYIEuJMT+Xr+/PKgVzL8XYLRhDuuaYgU
 NdBw==
X-Gm-Message-State: AB4q+uFgIp2eEZiMPchsxuG9hTsobPvm3/PsMrx1/DYJ7O4Zpc0Yl9cD
 ecK8nfWSpm2VQadCH+3n5QDlmbxjMTWilCpg0dKb/5VWKyrYHFNFSWBE7ud6OpMS0GDLkNKhyIt
 Q7/Wp/gc=
X-Gm-Gg: AZFdTZd6n0GhEhjQ6eLBB8MyBVzXtiiQFp3rdbT/zwxnYrrgXxOZgCdvH66Il9pWpzJ
 ZpwTEoCGAyvGHsYVx32B7Z6raAfQ6KpL95IQUq5MHF2V91MI6yX8F1qr3flbfd6bbsEjMRpCOzp
 0Jz4FCIr/ZdbYg3811FmzmbiydXSxYFU0229SJ8sN+zwU2x8RJxBLcKBXU4XD791y52DtZl1xLB
 rCu3yyz+wyA4MuKFU36buPERS2JETEPMLC2mt64EDarfeoU7bFFskjRfBlLKdNoXuvZsdU6xYHN
 IKJeHRWp5dcQkbhCB4eux7sNLrsdsFsqKv2fVmx9LTVkXAES6Z9kWR1nEwx52BeUoPPoJBF0bNN
 gwFPhbLa7j7Y9o1E/fEzUiLGnklcenS4ljmW91psZXfPO4zgd1qTTUrOfFVgDI9/QKiZYV1nQGS
 4pYs4Xg9VEtflBijdl+acseL9dS0K/UIgseZAezH3igzYPz71Vd40hoOhnLkwuX+p6bvL/Lj1sQ
 qV4QQyaTAbEv2kRrzNa9Rtl8c4X9RE4GCvGjrxlOKnKWp09RREJ6XzoppCzWxKEWvptuNuV/cE4
 wjsQxSQrV67/E+Gs8AFRG7zcYM/QqG9J5jvz2TtZlJZ7kUovbijcIJLwdQeJrIYSPxcbdg+kj3Y
 9BUt0YF2irKb5XoyVCPewRgRHbl5nRBAELBIW58Lc8pMoA9AHALxrJqU=
X-Received: by 2002:a05:600c:674d:b0:4bb:6814:7391 with SMTP id
 5b1f17b1804b1-4bd92d3d312mr3423795e9.25.1797361605360; 
 Tue, 15 Dec 2026 11:06:45 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm284841f8f.41.2026.12.15.11.06.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:06:44 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH 13/15] hw/pci/pci_bridge: Implement pci_bridge_engaged_in_io()
Date: Tue, 15 Dec 2026 19:06:25 +0000
Message-ID: <20261215190627.3850482-14-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215190627.3850482-1-peter.maydell@linaro.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement a helper function pci_bridge_engaged_in_io() which checks
and warns if any device downstream of this bridge is trying to do DMA
to this PCI bridge's control registers.  This can be used in places
like rp_write_config() before calling pci_bridge_write_config() or
pcie_cap_slot_write_config().

For PCI controllers, this kind of access to a control register is
always something to warn on, because in real hardware the PCI device
can't issue memory transactions that can reach the root port control
registers at all.

Cc to stable as a following bugfix will require this function.

Cc: qemu-stable@nongnu.org
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/pci/pci_bridge.h | 20 ++++++++++++++++++++
 hw/pci/pci_bridge.c         | 16 ++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/include/hw/pci/pci_bridge.h b/include/hw/pci/pci_bridge.h
index f114f0a6517..3939d6ab190 100644
--- a/include/hw/pci/pci_bridge.h
+++ b/include/hw/pci/pci_bridge.h
@@ -148,6 +148,26 @@ void pci_bridge_dev_unplug_cb(const HotplugHandler *hotplug_dev, DeviceState *de
 void pci_bridge_dev_unplug_request_cb(const HotplugHandler *hotplug_dev,
                                       DeviceState *dev, Error **errp);
 
+/**
+ * pci_bridge_engaged_in_io - check if any device under this bridge is doing IO
+ * @d: the PCI bridge to check
+ *
+ * Returns true if any device downstream of this bus has its
+ * MemReentrancyGuard engaged, meaning that it is currently inside
+ * e.g. one of its MMIO read or write functions. If true, this will be
+ * logged via warn_report_once().
+ *
+ * This should be used before calling functions like pci_bridge_write_config()
+ * or pcie_cap_slot_write_config(). If it returns true then the guest is
+ * trying to get some device on this bridge to do DMA to its own control
+ * registers. That is not possible on real PCI hardware, but it can happen on
+ * QEMU due to deficiencies in how we model the PCI address space. We mustn't
+ * allow the device to be re-entered via e.g. its reset method or hot-unplugged
+ * while it is in the middle of DMA, so the caller of this function should
+ * abandon processing the write attempt.
+ */
+bool pci_bridge_engaged_in_io(PCIDevice *d);
+
 /*
  * before qdev initialization(qdev_init()), this function sets bus_name and
  * map_irq callback which are necessary for pci_bridge_initfn() to
diff --git a/hw/pci/pci_bridge.c b/hw/pci/pci_bridge.c
index e85932e41a9..c2322c8c864 100644
--- a/hw/pci/pci_bridge.c
+++ b/hw/pci/pci_bridge.c
@@ -35,6 +35,7 @@
 #include "hw/pci/pci_bus.h"
 #include "qemu/module.h"
 #include "qemu/range.h"
+#include "qemu/error-report.h"
 #include "qapi/error.h"
 #include "hw/acpi/acpi_aml_interface.h"
 #include "hw/acpi/pci.h"
@@ -248,6 +249,21 @@ void pci_bridge_update_mappings(PCIBridge *br)
     memory_region_transaction_commit();
 }
 
+bool pci_bridge_engaged_in_io(PCIDevice *d)
+{
+    PCIBridge *s = PCI_BRIDGE(d);
+    g_autofree char *name = NULL;
+
+    if (!qbus_engaged_in_io(BUS(pci_bridge_get_sec_bus(s)))) {
+        return false;
+    }
+
+    name = qdev_get_human_name(DEVICE(d));
+    warn_report_once("Blocked reentrant IO to PCI bridge %s control registers",
+                     name);
+    return true;
+}
+
 /* default write_config function for PCI-to-PCI bridge */
 void pci_bridge_write_config(PCIDevice *d,
                              uint32_t address, uint32_t val, int len)
-- 
2.43.0


