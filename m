Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCB7606A330
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o6sLQ2tI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuMV-0003o2-Mb; Wed, 02 Dec 2026 19:07:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuMB-0003jF-7s
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:29 -0500
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuM8-0005Oj-5s
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:26 -0500
Received: by mail-pg1-x52a.google.com with SMTP id
 41be03b00d2f7-cdb2893531bso7360977a12.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256442; x=1796861242; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RcDsWaloX/gliGRjsH7bOgHfD+dXwnMGbaQyv3jMNrg=;
 b=o6sLQ2tIKZlvop9HMPcZMDN50uMK6sdBHSDoXmakAUPbyQjxJztwYl6rVajrzLRgCr
 UA1VqHkrec17LzVsiJHsMScofkz+cewpjCZJJ6GmZwOQ4zLzcTlQVID+dWvJEybjz5hv
 YdwCygTHzmkBFjDKdBs1m6HHavnRRSzUfgWeQOMjri4U7xFr/vL7qf7CEUN1D0eg4g4E
 4vbMCdzZG1UmwEo9iYQ5dZWrCCiP9QupcaLmUxXKIDAgEUBciUCGHxrTb5sJz/ekuVHZ
 1lDf0IBigEKjU70LmGHq+sasclqtaddNncWvey924Gp7bRN83StZ8ZBDioj0nyNWSUGR
 wPUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256442; x=1796861242;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RcDsWaloX/gliGRjsH7bOgHfD+dXwnMGbaQyv3jMNrg=;
 b=T0vp4n+5LTtP80fMVIJbaHgJoJ/BU34jKpzhoBNGIIG7cgNtRkMA4LPGj2/uEGUGTU
 itWdoAeTYQD9yIUp9ryvyM/Z6EsMItIba0nzs9o2UPlfCLCOrYFMoWewR9HQA+vq/YNN
 p8/0EO9fEGQ0K0cNreZWqonbZtC+PGhcbAGvFUskH6/ns1lzI294OsDQlVMnF0fkFm8j
 v2/C9zxsoMIpcBOZ4kpnvwTdzcav+SZT8xRsA4SK1xAHwCkB1fIALUkqt1DgVtY+WnG2
 tm4UEw1NpBPgahmafTUJWwD/Lrvs4jZ3UVXCksA45U0o92ubfPTmhWnU/fylPhSsqC6h
 FcsQ==
X-Gm-Message-State: APuU4Z/dwhc5EJPG2OgpqNsv0P2uQPo3V5u1jzJyP8el/1g+EtnQUE4h
 tILCoJvOVDC5ubXzzWmaj3EHjgoINKEU1zwdgElGeN35jMPzMSfWiI+ulNRPiA67
X-Gm-Gg: AZFdTZezTmmei2fc8INNaQOOcGZbIMNGNUSQRZX2lXfYOMs1CTIuEauzGtRFZpChVPd
 LYh3D+wq0OF7blojR6fm8G3KRarAbLzGT+DgA+r4diHt5oU/En+D65ojTvRrdShnfbic/iLP3Ff
 Bt5oO9fgMYmaK3rfLNTqxRcWnTqSiCtb9YWeQvkqY4EibGGLH2JjtiVunDzdc8Ne2cU+1zUhz0R
 r2ZWkPMXkcvffPigo5y/za7q3kv6tVfWj39AwIBxym9Tw56ibNfyyWgGNQXlJgDAtZwAtzNTPoN
 WtZZ3mH9rU9TGe0UsXlvEH4G6hwwYhMMunGQMp2v/kLiVgKRgwmqMPFBupgd7F0T+Pk7WM3ZjgS
 E0/fX+rk7koRFSygcqfn2CSIRsBc4I5Rdc/Ra+jouO4klt+PkbgsRKMBeoeJsqoMNH+1oY7KpjP
 bGm2RAaoZS3kL6XXcNZHoiSzVlvpTe0iqKWogFrzbZ78ps0XmJ0AOp6hEqh7yXFBwEj9wv0j/Ri
 v8F/vSvMGCSDsc2PXdgxXT9WbD1U91W3MXN+Rdy2K9FExZu2cJOFLEMPL6hkbmxPHcIWvemlzv9
 6fJ7M/JUVLW8bNCaR+bQl1N1wUBd8TfJ61u7kUhR47VYVgX5aA3l8GA9JBClJXftyiHa+poTd7z
 zzBOkTLNbIi19kIqemCecLC+6cck5Bug=
X-Received: by 2002:a05:6a21:4eb2:b0:3e1:8563:2a2c with SMTP id
 adf61e73a8af0-4014ce5d948mr46790891637.40.1796256442430; 
 Wed, 02 Dec 2026 16:07:22 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm22727840a12.15.2026.12.02.16.07.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:07:21 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:07:16 +0000
Subject: [PATCH 05/17] hw/net/lasi_i82596: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-1-v1-5-ede819bdf74a@gmail.com>
References: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
In-Reply-To: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52a.google.com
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
lasi_82596_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/lasi_i82596.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/lasi_i82596.c b/hw/net/lasi_i82596.c
index 5df1a59617..ca4ffbaacf 100644
--- a/hw/net/lasi_i82596.c
+++ b/hw/net/lasi_i82596.c
@@ -127,9 +127,9 @@ static void lasi_82596_realize(DeviceState *dev, Error **errp)
     i82596_common_init(dev, s, &net_lasi_82596_info);
 }
 
-static void lasi_82596_reset(DeviceState *dev)
+static void lasi_82596_reset_hold(Object *obj, ResetType type)
 {
-    SysBusI82596State *d = SYSBUS_I82596(dev);
+    SysBusI82596State *d = SYSBUS_I82596(obj);
 
     i82596_h_reset(&d->state);
 }
@@ -155,11 +155,12 @@ static const Property lasi_82596_properties[] = {
 static void lasi_82596_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = lasi_82596_realize;
     set_bit(DEVICE_CATEGORY_NETWORK, dc->categories);
     dc->fw_name = "ethernet";
-    device_class_set_legacy_reset(dc, lasi_82596_reset);
+    rc->phases.hold = lasi_82596_reset_hold;
     dc->vmsd = &vmstate_lasi_82596;
     dc->user_creatable = false;
     device_class_set_props(dc, lasi_82596_properties);

-- 
2.53.0


