Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE6F606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owdWiipy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuMe-0003pG-0A; Wed, 02 Dec 2026 19:07:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuML-0003lu-Fy
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:42 -0500
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuMG-0006EA-Kq
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:36 -0500
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-cd60c5da24cso8171152a12.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256451; x=1796861251; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9kN+/RyCtCgxKir1v/vqF1rjlOtFmefiO3irXZPmCuo=;
 b=owdWiipydtU4nNJ9mvT0KegiZcSFkAdRZdbLuulPsCRs4J96ovpuwHdthMmJ+3pQP6
 2HAfkTE7rx1L9zIkFkK/HL1FaDbw4bo8a4gSlvK5oQhF24dOI8oK51OqjgNvzmcHh2Nj
 jscVgZhqkZcPcbdEcwRaP6Xs8IFAcQrSyjA9WmPQC8mMTPmtQ5Hf1v7qhMxWuD3O2eJ+
 VGMtAoqwHyQ8r+UiGjRqCBMg/U/5fzQ3N6CaUYYDRFtAjiVLNuLQQdmZiFSsw5Brc4TE
 hTG6nfZ0Uc9VnDUfCchijK9J9KMIbJRc3LOL/XqewQ8OlaN1l6o08D6meHzvR/IzA+AG
 UGrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256451; x=1796861251;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9kN+/RyCtCgxKir1v/vqF1rjlOtFmefiO3irXZPmCuo=;
 b=ct6lvLDWJyes3FW8/0DbwrEMBh2yQsJW1jnfQ0KjU7BRTKA7F4JyeRdA/atjD72o8W
 0dyYqa8qYGMdsT3OFDZuek8kuW2nuSqeoP22j/P8/XiQYCETBE7gzQEAKHddayQqoOe4
 +/bj7L+nc80L25/dS9BCtPgDgS77chNO0tEnJnAcwScIdV0ju1opzuoXtocAIe3fcksf
 RavoHYOCcxYbp8t0KLWalaC0d7WpoKFN72hWw4n5Vz9YvpeFl2F88MD/uLPLaGqNRtH8
 W1VTOVpbQ35AZCU9WB6UrFmGe8sq4XZbbKJBaQG2LurTX39rN9c6/1sVIhVoXHGAs2bg
 9jug==
X-Gm-Message-State: APuU4Z+whXeDwCiwUc1cmknr6Sqx/ymNqYPQJJSitpj9rCRR87bCCUEf
 e1GuvTR7zxSbUpEPhPRoAX3iJQ3o8LY9nCXVKu9h1UBfsHXdfIPg6mdj9vtdt2HV
X-Gm-Gg: AZFdTZf52GPT4dMXo2YG7F206ll1bJd3UTAQLUIb0Ahtsef1w1KrGtsyJKbMKzAo7XW
 EXT86ARU7DL46rKhdLgHKAglkuyQ7KTCNkgaY5hyaMFhFXnxbuQIUP8DxLyeMdeWHnHXstzamEm
 6eg+OOVrhtHjQjjKzHK89sF/z45/iWt3dIeiafeuyJgZEuUCU3WpaiVs8l2RcHy9NhDBUUOsMsZ
 8Ljg5l/pH2EoFSp2QbGyMIeOdsolSED9SKX5ikPr6mtB9na57L2rOWVS/TFH7TcFSZsw0VEAIdj
 pUErvSSN0NbZgn48Qs9gja8xWSXFI7OUkuG2lOHqy0T2v7l78SJkyz0tG9qNZNhV/w046ZJDNNs
 inHsJwdqYSEYGOYIz0ps9eJmjQQlHdW0KwlXbFYogVsqX3W1/kSk0xNlfvjvaK8gR/wk+AqcvGn
 71c4oKRZPnRIImcNCrrpZCYW/5BifL0YmvCrvyzyqej2mGHMOzoj5qyK0jjguUdGFUjMG/rHldp
 mScnTCe0/YXWAPcT5lbo2BAfTygpDKRt/2Am7HzaZ/sb+d1QZh3wFko9F1ydrqBvQ+aji8V7WEj
 46WW/W6YdE0auItS2Ar6ycZIH03effLhNi0oLLt/lEK6HT8bsLDtPCM3La2VlGzhnTeMEbdJ/xE
 WXxyIt0dT0Rk1oNcuZw1UHIrvx4zSbYw=
X-Received: by 2002:a05:6a21:3b8d:b0:3f7:7e3c:af64 with SMTP id
 adf61e73a8af0-4014c350872mr50168220637.43.1796256451058; 
 Wed, 02 Dec 2026 16:07:31 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm22727840a12.15.2026.12.02.16.07.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:07:30 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:07:22 +0000
Subject: [PATCH 11/17] hw/net/stellaris_enet: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-1-v1-11-ede819bdf74a@gmail.com>
References: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
In-Reply-To: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::536;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x536.google.com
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
stellaris_enet_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/stellaris_enet.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/stellaris_enet.c b/hw/net/stellaris_enet.c
index ac7924bdd9..8344818276 100644
--- a/hw/net/stellaris_enet.c
+++ b/hw/net/stellaris_enet.c
@@ -462,9 +462,9 @@ static const MemoryRegionOps stellaris_enet_ops = {
     .endianness = DEVICE_NATIVE_ENDIAN,
 };
 
-static void stellaris_enet_reset(DeviceState *dev)
+static void stellaris_enet_reset_hold(Object *obj, ResetType type)
 {
-    stellaris_enet_state *s =  STELLARIS_ENET(dev);
+    stellaris_enet_state *s = STELLARIS_ENET(obj);
 
     s->mdv = 0x80;
     s->rctl = SE_RCTL_BADCRC;
@@ -504,9 +504,10 @@ static const Property stellaris_enet_properties[] = {
 static void stellaris_enet_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = stellaris_enet_realize;
-    device_class_set_legacy_reset(dc, stellaris_enet_reset);
+    rc->phases.hold = stellaris_enet_reset_hold;
     device_class_set_props(dc, stellaris_enet_properties);
     dc->vmsd = &vmstate_stellaris_enet;
 }

-- 
2.53.0


