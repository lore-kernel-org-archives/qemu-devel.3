Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66578606A32A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcrxbGP3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPOr-0000r0-9p; Tue, 01 Dec 2026 10:04:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPOM-0000eY-7h
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:03:38 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPOK-0008Kx-8W
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:03:37 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-cdb9f760337so6367394a12.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796137415; x=1796742215; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hcpZzOeUXcEY65KiPuDBQLO5aft56+Zo74WC2t33mCQ=;
 b=UcrxbGP3kmghJV8LBRJQ8KHoBjIZovws+mz4GnPmkIIi7xzL5J8KaLH0yyeX9PyoXH
 y6E+5agp5hSqW0t7kPlMlZUY2ztajpnHBR5YnMkgE7m5G/nbHCTEa1Kev3QC5PJrcqmk
 0lI1OSDLQODigAKaPdPyifvBOrRiX3CoYi8fMTS+N+LoFN5zKzMcw/ccHq3lMCZposKB
 voYTIL/C5uAxBAAJsGCAtDY3vWoTBDgmnhSd3H4aHxOeO3fCclRzTJkYANFjonmhI6id
 1uzgBFnAaWUuWiqaj53rzmL34twWHVfU/PyU9+e4muWNKe/QVLeI1Cuyyy+iDU1HzVpV
 TBpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137415; x=1796742215;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hcpZzOeUXcEY65KiPuDBQLO5aft56+Zo74WC2t33mCQ=;
 b=EBMlmWT3g0xYVHF7QLfjYXPfH0xmlBQ932n4H+TxDV6PdenXpKlaSZjGurvQRUhGKa
 3z9WsiUHDbd24TJQyC0GNkWeiRMTd5V/z1A5LwF5xOtPOAgBlUzmTzbwcmJz6A8mNE1m
 KDOoXO12nSoWyVItkRMQEx16UsXGltfhyFuZDFVO0sWqdAagETuTayPD6ZhdBTSHH5w8
 L3bbCaVkXzKHSSZfJQ4IYY10oAo4ew290wEqD3xthF7sO6sDMtCn2xS3bcmviLh/UFCy
 BEeX6TekAgdvANe9u+eHduyd0SU1BN859qhLMUgyAHPPMw0ij9j6mxoKUAPUl5gjydS3
 +TxQ==
X-Gm-Message-State: APuU4Z8AY+a+OOzg76opgZR0ztVRUoqAJ5p4trVL5UMk/9FPBcHKXZbH
 KZMHI8oeKhGkhJYnPY3whP+6Nca3gQ2gGpBmf6KGqWe8OZO4YFqWXX2U
X-Gm-Gg: AZFdTZflBm51ohR+YmlWaSv9WzoG4BtChL1SDzhDC06j5qvWGZ4UH/WMM60g902HPeE
 qeMdKU7OlcDU0y9Q2DHPe+nCJRgDLw/+AtLNnVOvvMp6cnBFSuAZt2TUhR9ehHOSQmTXUQNmxdU
 20Xl5SaKzoeUx8rNAn1qmDFSqR9qzMsTyf2pzUwrfWgxYa+5/3hITxiFiMPL27L0651CZhr5gb7
 9BcIS6zxBTxKZAOT7EmK5bXJu/awvLq5QrleLb1o6jRwhspX1T+lzvRVs2f5Zm1mjxTokiNyUYC
 eBoczys/2DJ4LAiWOSVzkCb85PYPvoV7ZS+joaqHOtm9T8YA/x0Subvl6L8vDj6VZXPR2/RqKZ/
 9t4GuYRvbV51CYQ3KlrG5LNAVHwSdHFwdMzBGj3xYQNuiUo3PKE6PcVpfXy9CTTnFFLHCks670t
 K46b1Ne4y/D4t140opColja3Y5By6C9dUFbTDWi7y5mhqdYWqJrREmXGTVDsS+AhBioHD7nxoTD
 7jC2kR/E+hyUgN1BJ6PnxyRL4Ttz8YqMGtdjMHDTHLROeb0Mx/K14HV1SavPP9BRfGoQu6MtwiQ
 Me0tt2hbvpz6oKVVmwfFrv0W5kfPP5ZveA/AM+KzdNDp102uBdZzt1mmz+GXpQjw3hA86b08F/3
 s/lP1a1vkQExp1xYRF59vBJ7bQXU5Y9KWf66kqoG7Kzf+wAguv4fg
X-Received: by 2002:a17:90b:3cc7:b0:3b3:c6b1:2277 with SMTP id
 98e67ed59e1d1-3b41c93cdc8mr26302939a91.32.1796137414605; 
 Tue, 01 Dec 2026 07:03:34 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b6fc28asm29133768a91.1.2026.12.01.07.03.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:03:34 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:03:32 +0000
Subject: [PATCH 2/4] hw/nvram/fw_cfg: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-nvram-resettable-v1-2-eba0a38e92cf@gmail.com>
References: <20261201-nvram-resettable-v1-0-eba0a38e92cf@gmail.com>
In-Reply-To: <20261201-nvram-resettable-v1-0-eba0a38e92cf@gmail.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x529.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the Resettable interface by implementing the hold phase in fw_cfg_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/nvram/fw_cfg.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/nvram/fw_cfg.c b/hw/nvram/fw_cfg.c
index b057d87..8a980a4 100644
--- a/hw/nvram/fw_cfg.c
+++ b/hw/nvram/fw_cfg.c
@@ -552,9 +552,9 @@ static const MemoryRegionOps fw_cfg_dma_mem_ops = {
     .impl.max_access_size = 8,
 };
 
-static void fw_cfg_reset(DeviceState *d)
+static void fw_cfg_reset_hold(Object *obj, ResetType type)
 {
-    FWCfgState *s = FW_CFG(d);
+    FWCfgState *s = FW_CFG(obj);
 
     /* we never register a read callback for FW_CFG_SIGNATURE */
     fw_cfg_select(s, FW_CFG_SIGNATURE);
@@ -1164,8 +1164,9 @@ void load_image_to_fw_cfg_file(FWCfgState *fw_cfg,
 static void fw_cfg_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, fw_cfg_reset);
+    rc->phases.hold = fw_cfg_reset_hold;
     dc->vmsd = &vmstate_fw_cfg;
 
     device_class_set_props(dc, fw_cfg_properties);

-- 
2.53.0


