Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15839606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FFDpfaoG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuMU-0003nt-PD; Wed, 02 Dec 2026 19:07:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuM6-0003hh-KO
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:23 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuM4-00051b-Hv
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:22 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b532dfb874so4222330a91.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256439; x=1796861239; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MCL8uW9V/oX+M/fp5AiUfTkkkwS7jWMGVMWLQ+p3Mts=;
 b=FFDpfaoGhEQWBUZtHMxWFi89u+3ca3wDhhCp/qyE20mwVomB4X1MT92wm8vLrwfKnL
 6DdRyTwGw0obfAIKNhbHtvZyq2838DKF26Lt/0/0EYhCilx2skm+FMXCtdIsJ9a6GjRR
 0xUxYEG0Sy3+c/8u/Wu2GOMnNQjE7PEbHIx1L9SI5rQF9pn49BVjnGl7I2GwNXWNK57T
 gVaN9IcIy/Vt9+2ujwTfhRMBZUD19yCrRQVjGvehenll0NvjPUpNNTd102X81D/Sx+qB
 Cs741B1+pEFoCyiWdIT4x2tKHaKauvWBQQSN+FtnEHozzIcV4dK2zbOB0vD2i/mi5VYQ
 PyAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256439; x=1796861239;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MCL8uW9V/oX+M/fp5AiUfTkkkwS7jWMGVMWLQ+p3Mts=;
 b=H7KKqCcPnSNXuB0lfKQpRF+6cQ3aO7ZH6jmxfujDjMd4KSDCkHIPz8PHe4/EQw62YP
 D5T6qMHtidmEUGAbYsRcreGQvJqf3A4CUxB6ilqU4KQc3MMqbDDZBOf8jIWi1OEDZRwT
 usE+fk+djHlxoN89wPPggFAOgQCGHF+cVaZM7OaKpmywdYRw/k8wgM9mPIRzl9/vQqQr
 aCNcELOd2o4u7eSD6faDOcoJFBJJ1QEb+XTVXtBSD+xAEnc1ui6Fgx6A5/X33ViqSWSo
 E+5IfmB/VjqHBZNnbkRA4sAQ/UPdjGmv6ljWB8aAusf8909Eryin2JQ4Tq6h6l3o1TzU
 knJA==
X-Gm-Message-State: APuU4Z8yhtNGbK0VLu2VHMcH315UY2Utq/nBC/AbkArXvatfjEAxkHGh
 7NqL2eKB+XKMOL/PMWIGH5LsdWyVtsql4DWYT9EOdHLG3XpfOzFt9Ynh/nlBvzCs
X-Gm-Gg: AZFdTZeSxRoIf6VNpbJHhvskn3nUpSJhyyey5BOCLjyQTpqrb8X7HFn5lmy9vRd0tLP
 zy632RavYiuKRD/Xauh1NA0C/ZJPiLhMYnlkwsurqJHRq8m63EhVohdhqyyX+UBMkvK2/A5Y2XF
 843vfC1WYkJwaRV4B0gJS20Ozr70NynS+C/KsEm1OSB8g2w7GOW5wr2+DjTb3LLDl/pLZ1ix1s7
 kX+nKogXX1E13tx4FulhbStSsl7CBN17nh2msugTAzCIluvedtPSR+CClM3x/mfq4n2y8ZR0xzG
 w1AXSxapjRm/2kGGBPfM+tk5J264JCVyFmGaLg3T5PEpJsZRa1wNP1qfVqKOfEMS5YxBA7gwRsk
 D3DqsCA/gP9b3OO5n+vgoIUf0NnkhCtVoIWXY+wTdqXHAxRHaUZJ7GJs42sLOSVCkaouCswnJ6W
 /eWEAQZpz/Mh4y4vlTmerM14cs5df98ucFnrVr9NbU/TS5lyQ9mkNgc3E6YATN357yfccsDssOH
 Hc2DLP6sNXUDTXJ1YBTqc/ChYdgFctq0mPfpEIktVixOhZwDypIoc+B/HYnetPL3PN2KYJXXAIK
 ayGRpQcC/CoJQEnCB00KpEYdH2YSOLxEV6UdDDktN6EkZQxJsxXyO3l676zUz9W45QDJpe+IH97
 J1mRhAhT34F4HkwS7bwj4H3cuoVnXFew=
X-Received: by 2002:a17:90b:5287:b0:3b4:d22:8601 with SMTP id
 98e67ed59e1d1-3b41c8fa9c8mr40303034a91.23.1796256439053; 
 Wed, 02 Dec 2026 16:07:19 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm22727840a12.15.2026.12.02.16.07.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:07:18 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:07:12 +0000
Subject: [PATCH 01/17] hw/net/cadence_gem: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-1-v1-1-ede819bdf74a@gmail.com>
References: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
In-Reply-To: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
gem_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/cadence_gem.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/cadence_gem.c b/hw/net/cadence_gem.c
index 7456f0e18e..d7e510d259 100644
--- a/hw/net/cadence_gem.c
+++ b/hw/net/cadence_gem.c
@@ -1471,10 +1471,10 @@ static void gem_phy_reset(CadenceGEMState *s)
     phy_update_link(s);
 }
 
-static void gem_reset(DeviceState *d)
+static void gem_reset_hold(Object *obj, ResetType type)
 {
     int i;
-    CadenceGEMState *s = CADENCE_GEM(d);
+    CadenceGEMState *s = CADENCE_GEM(obj);
     const uint8_t *a;
     uint32_t queues_mask = 0;
 
@@ -1878,11 +1878,12 @@ static const Property gem_properties[] = {
 static void gem_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = gem_realize;
     device_class_set_props(dc, gem_properties);
     dc->vmsd = &vmstate_cadence_gem;
-    device_class_set_legacy_reset(dc, gem_reset);
+    rc->phases.hold = gem_reset_hold;
 }
 
 static const TypeInfo gem_info = {

-- 
2.53.0


