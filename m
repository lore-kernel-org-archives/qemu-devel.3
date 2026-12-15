Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE69606A324
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SxFajo14
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdXrs-0007sA-CI; Tue, 15 Dec 2026 14:07:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrS-0007lF-Ol
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:55 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrK-0003ok-TC
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:50 -0500
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so836868f8f.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797361604; x=1797966404; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ImOjykCy92CL1BNQtsIlG/jcZnd2bcJLp3M1BznUFA0=;
 b=SxFajo14tR/5IWOEPoPqNBsqK+UIJr67L7qUKyYN6gS5RoRQl5H1UYOVZLbtTdmMqD
 etgsHuJQaBqBxMgmOVPJZMHC39NsPB9KHAThwPLilpPxlvohbQqYOtCnkzIHIb2Bqdkt
 wvpy4pNopb+Sw8yVWi1gRdzCxD3DOZYLwAo7vM/WrtyHpls89C6uyzYT560dyvVg+HGH
 OGWsdBASaDA2wdnoOwPgIjQxOK3yWONzGhB3S/fm9cyJJCGasoJfavFRJ/G0qbb86dKz
 K8H+iD5/M8Xcja+9tiRCcq0NQSFZBIzrfMSu+1pvr6HPRdtBZlyWk+pnEuvKnyOHpruk
 3Fuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361604; x=1797966404;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ImOjykCy92CL1BNQtsIlG/jcZnd2bcJLp3M1BznUFA0=;
 b=cv856pyHg6J0EXIc+cHy2s1eLCSdz2PeD3046SeoC4g8Spe/iKiaiDPa3VAcGNgIjm
 G3rEddaBvBvknMoftHQSX7ZhRuAXsffknIJN48aH0yJG/RNiDqNZaLqt+BhD/iqGTXcl
 wwPruwK1GxaxWyL7tBaxQTH913UaHsTsOHTXTWv/SeftfRdlH/hYqjvundL1yy7JcQ3o
 dQ6Mp0w8E+IlB32rPHlvRMenI0M/cB5aaAz0dbf1v0syo+A1NPCzCE99fkYs6LNHmhi0
 O1/XxPW7HEchmL4gFb53tpUgE7W7TpBXFsveR5Cejtrw/kHTIAEMQQNJw3mLCD0tDj91
 U3Rw==
X-Gm-Message-State: AB4q+uGqM/izokl8xfbM6RkbxcCCSj594BLq+7oKD/wHcbSGuZ+cys2A
 hsxjQoD0n7etxbtdmkzoQA86tekWfDkHyuU0sm8jCL51Y4lToQAEdGhlf74umYzNotzUNBDeFPx
 Nm6Li/zU=
X-Gm-Gg: AZFdTZdbM5wQqfT/XfSN3h3N/xgq9J9m1cagBZj7rA8nb/p3CUKsMowvbO3ZOY60IJS
 X+r7opmBqXcQxJWU/MA7pzrlF2us5B20gJJKM5wYIpqQMCqf9+altyT7aQAyG4WMUaekF6Rdxd2
 BGcuwbTxCoeU/Q7b1YI7yi1vUXhSrl0AfuGwbY4mJXwR7B55Yz0/TERai9R78xJp8VLETcP/Tkq
 Wxuv0OBhqwkN1nwqldH5IelfhD/ENBE0MMNpyhd1viEbzLqRcmW2GqyQcUkTqq87ieYsXq+7k0j
 2AVKNS4xrDyCrGAaGbKJ5MoLVcPDfefKm6NeM2vbaWUsR3NZmptZoT8ub1prBmFecGHW68BMGju
 Tp3kASchc5ofIvipSh8DqvWaUx2ga3O0F9yAxtK4Diiu3Y3JvdWvg12AE27ivTFUXU/KmkdAH+H
 M/2uLwzZBr+lGe6go2w8c7yVj2KAd7r6I2huZM3zg5E7OFp69Rw3c45NMtte2LznEEHNAUK+xeU
 LPEQHv1OTYXIcphczwl/V8IhWVPIIR+o5kzEK7SuID0vvDfWtopwMUUGrZSHc/1F8fidwT21+K6
 LNFvZ0YyvUgz9K/f4zNP2800k6RMqJ3XlwM5xXsrd9iNxjGa9RBMloRdYl04V1pgPSeTaiwosTr
 A4hU4QC+DxbTQuY6x+R6GadqNSzL9puX+L+gg+b8HUF2T9y1Co+JDGYk=
X-Received: by 2002:a05:6000:40dc:b0:4e5:1d33:66b7 with SMTP id
 ffacd0b85a97d-4ea5c41db2bmr422115f8f.34.1797361604368; 
 Tue, 15 Dec 2026 11:06:44 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm284841f8f.41.2026.12.15.11.06.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:06:43 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH 12/15] hw/core/bus: Implement qbus_engaged_in_io()
Date: Tue, 15 Dec 2026 19:06:24 +0000
Message-ID: <20261215190627.3850482-13-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215190627.3850482-1-peter.maydell@linaro.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42b.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement a new function qbus_engaged_in_io() which returns true if
any device downstream of this bus currently has its
MemReentrancyGuard engaged.

This can be used in e.g.  the PCIe root port controller to forbid
attempted accesses by devices to their own control registers to
trigger a hot-unplug or a reset while the device is doing DMA.

Cc to stable as new function will be required for a bugfix.

Cc: qemu-stable@nongnu.org
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/core/qdev.h        | 12 ++++++++++++
 include/qemu/mem-reentrancy.h | 12 ++++++++++++
 hw/core/bus.c                 | 15 +++++++++++++++
 3 files changed, 39 insertions(+)

diff --git a/include/hw/core/qdev.h b/include/hw/core/qdev.h
index 1330e0153d4..e75faa61ae8 100644
--- a/include/hw/core/qdev.h
+++ b/include/hw/core/qdev.h
@@ -869,6 +869,18 @@ int qdev_walk_children(DeviceState *dev,
                        qdev_walkerfn *post_devfn, qbus_walkerfn *post_busfn,
                        void *opaque);
 
+/**
+ * qbus_engaged_in_io - return true if anything on this bus is doing IO
+ * @bus: bus to check
+ *
+ * Returns true if any device downstream of this bus has its
+ * MemReentrancyGuard engaged, meaning that it is currently inside
+ * e.g. one of its MMIO read or write functions. This can be used by
+ * bus controllers to forbid access to control registers that might
+ * re-enter that device unexpectedly (e.g. via reset or hot-unplug).
+ */
+bool qbus_engaged_in_io(BusState *bus);
+
 /**
  * device_cold_reset() - perform a recursive cold reset on a device
  * @dev: device to reset.
diff --git a/include/qemu/mem-reentrancy.h b/include/qemu/mem-reentrancy.h
index 8feb0e7509a..641908e7b51 100644
--- a/include/qemu/mem-reentrancy.h
+++ b/include/qemu/mem-reentrancy.h
@@ -108,4 +108,16 @@ static inline void restore_reentrancy_guard(MemReentrancyGuard *g, bool prev)
     g->internal_engaged_in_io = prev;
 }
 
+/**
+ * check_reentrancy_guard: Check current state of guard
+ * @g: guard
+ *
+ * Return the current state of the guard.
+ */
+static inline bool check_reentrancy_guard(MemReentrancyGuard *g)
+{
+    g = resolve_reentrancy_guard(g);
+    return g->internal_engaged_in_io;
+}
+
 #endif
diff --git a/hw/core/bus.c b/hw/core/bus.c
index 53f392fdda8..a2e53455f7d 100644
--- a/hw/core/bus.c
+++ b/hw/core/bus.c
@@ -70,6 +70,21 @@ int qbus_walk_children(BusState *bus,
     return 0;
 }
 
+static int qbus_engaged_in_io_devfn(DeviceState *dev, void *opaque)
+{
+    /*
+     * If a guard is engaged, return a -ve value to terminate the
+     * walk and report this to qbus_engaged_in_io(). Otherwise keep going.
+     */
+    return check_reentrancy_guard(&dev->mem_reentrancy_guard) ? -1 : 0;
+}
+
+bool qbus_engaged_in_io(BusState *bus)
+{
+    return qbus_walk_children(bus, qbus_engaged_in_io_devfn,
+                              NULL, NULL, NULL, NULL) != 0;
+}
+
 void bus_cold_reset(BusState *bus)
 {
     resettable_reset(OBJECT(bus), RESET_TYPE_COLD);
-- 
2.43.0


