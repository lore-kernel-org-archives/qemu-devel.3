Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE17F606A330
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0yQG1rX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOZl-0005vJ-IS; Tue, 01 Dec 2026 09:11:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYOZT-0005st-Dc
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:11:04 -0500
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYOZQ-0000A6-Kf
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:11:02 -0500
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-cde0daf3a2aso5188643a12.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796134259; x=1796739059; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l7g6dSFXM6wGSxrbj39V/nvCqAyadA1etnNv12zq2h8=;
 b=L0yQG1rXX7gRtHUE2awtn3UtXXZohWLqXgtGVTssJsWnWHX3CvuPyHRiZq7nTkVIUM
 flnJMjXxs4RQS7xGoqpSdibx3hd20EvXn1h5AHuoTi0R9sOHh6JFdjzE+puhh0L1Lj8m
 dv8L/+MAbd8Be+gUdenPScdJZV7gqozhPLcRVmb9GLabGeZgAsqEUMJiGDIWm0vYIQVj
 EFl537jhiFhGjTkj0FTLxyoRjjbP0zDD8OohNrvzEZd2iaW5zgqS0ekMWJzBPmzUJgX+
 JDk6/B2MaysodCkND3n1w25pMctEA7M4NYTaR2SJHaI0YLI5X7XdpdT5APAY5uxfwrO7
 DOaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134259; x=1796739059;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=l7g6dSFXM6wGSxrbj39V/nvCqAyadA1etnNv12zq2h8=;
 b=QM+wA8k6pFpDmN5fTOcJe0ZRGv7DeV578Luy+C64gYW+D2LjNgXXPcDTd0nTmb3gtz
 /z3y2eJ/49irR0Dkopfomqvli0w1pQTNduO7VpLwIKCOMA6HGLvAADvyUqFnkS3/CQlC
 tibam6OGAgB8Y16ig6uxI85Oh0jt5nh+iMnmqZWALExqz0n6aqPvDGZbNA4yBi5msMdu
 nwz6JUoKIzPTaq+Qv4n+5qxATPMUSM7bG7CaXQ1Xqc8UhqGYMIESO1riqgHjgCOInnT8
 Fd5Xu9xRZw268+lOtaYvoRCz+6D8I46xwxxiXIHMH7zd4+XAd3E1CBDLvUlBXiFVQe0F
 fgNQ==
X-Gm-Message-State: APuU4Z8noN2KPo31tWoZq8WF6HlfqdbTEj2MPbyyrIrBmqhmov0dDqRH
 QKbprl0XgKmVOXEpgjG6WwrLUVEnU4hU7iVt8YVz1RWSyJJLdReHinL+
X-Gm-Gg: AZFdTZdCTVAqZxv5Dphn/WVio8oCkZ5nt4pJ30M9P4ZEksBZzA3RqGIY60EsAWBw4Br
 N/OLCfUPyncPbtqUOAYcxHhI+HEqCo3f9biaQ3sVFfAqezZIFN/fdBGNGz/70fzIqBEMRyzK2Dl
 X311oQtGIRmIPHCBqj3BfExxHv5t1hBs+Gmvb+RONLhfL4Wqeh7sGqVEhL/yOISqzwIchk3OqRl
 D/nFccsGZi+S8eVnLrgI19H4p1KaOnS6xddHRdPy40xhgGTYQrzb6IKye+94F2HnOrEj48smT/f
 cgEc1nBduSYC8aAd3E7LZ1bh7amlvGWxrA0kW49WyYuSPeaOXJgMP4YJxrtaAPWKkTQIwQfsEPn
 mGtSa1FIzqeHRQjMDDP3z8XkVRvDBS3q+AzWm+ahrjiDASwD2xOPU0OUEXRmk70ZaAoJOeACySu
 Cq/3rXV7uYhEzdMJDZ60tWFb/DhTf1HCwsjhtdO+eOYWwmhUvxqq+kKN9V3GBm6GQYsDNO5VH7l
 7A9fCZs+Zna2HBzbSITb4jTEl+nuI/XhD+IQJrXHcZj34+GXomO0U1/2EuM8+wQmxt7CeKDiDWI
 0X7K0QvvZgaMtB1Rmb1ssn7ob6vAhsSZ+nMhGNv/2hz7X2ejVWgL+zeOiVsSD6wCfL95Pk6BxH2
 y5ZDyPgOEsqnVDcw9aHIU7ArI4v1eZyFXqSL+4D5ePM6pLW2IP3iaWQ==
X-Received: by 2002:a17:90b:3d8d:b0:3b4:1982:473b with SMTP id
 98e67ed59e1d1-3b41c98a120mr29567801a91.18.1796134258558; 
 Tue, 01 Dec 2026 06:10:58 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41ad0a34asm57821578a91.3.2026.12.01.06.10.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:10:57 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 14:10:55 +0000
Subject: [PATCH v2 1/4] hw/isa/lpc_ich9: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-isa-resettable-v2-1-9e16fad75111@gmail.com>
References: <20261201-isa-resettable-v2-0-9e16fad75111@gmail.com>
In-Reply-To: <20261201-isa-resettable-v2-0-9e16fad75111@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Bernhard Beschow <shentey@gmail.com>, 
 Bin Meng <bin.meng@processmission.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::536;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x536.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
ich9_lpc_reset_hold().

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/isa/lpc_ich9.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/isa/lpc_ich9.c b/hw/isa/lpc_ich9.c
index b55b513..d9bbb6e 100644
--- a/hw/isa/lpc_ich9.c
+++ b/hw/isa/lpc_ich9.c
@@ -588,9 +588,9 @@ static void ich9_lpc_config_write(PCIDevice *d,
     }
 }
 
-static void ich9_lpc_reset(DeviceState *qdev)
+static void ich9_lpc_reset_hold(Object *obj, ResetType type)
 {
-    PCIDevice *d = PCI_DEVICE(qdev);
+    PCIDevice *d = PCI_DEVICE(obj);
     ICH9LPCState *lpc = ICH9_LPC_DEVICE(d);
     uint32_t rcba_old = pci_get_long(d->config + ICH9_LPC_RCBA);
     int i;
@@ -870,6 +870,7 @@ static void ich9_lpc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     HotplugHandlerClass *hc = HOTPLUG_HANDLER_CLASS(klass);
     AcpiDeviceIfClass *adevc = ACPI_DEVICE_IF_CLASS(klass);
     AcpiDevAmlIfClass *amldevc = ACPI_DEV_AML_IF_CLASS(klass);
@@ -878,7 +879,7 @@ static void ich9_lpc_class_init(ObjectClass *klass, const void *data)
     static const uint8_t acpi_disable_cmd = ICH9_APM_ACPI_DISABLE;
 
     set_bit(DEVICE_CATEGORY_BRIDGE, dc->categories);
-    device_class_set_legacy_reset(dc, ich9_lpc_reset);
+    rc->phases.hold = ich9_lpc_reset_hold;
     k->realize = ich9_lpc_realize;
     dc->vmsd = &vmstate_ich9_lpc;
     device_class_set_props(dc, ich9_lpc_properties);

-- 
2.53.0


