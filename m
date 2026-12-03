Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65CD606A330
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGIyLVWF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYz50-00078b-AB; Thu, 03 Dec 2026 00:10:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4p-00076s-8q
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:09:52 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4l-00066E-JA
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:09:49 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b0e0e65adbso6204594a91.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274586; x=1796879386; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E7ulhpFVIgtQR32yVLk29Fg5IYxgHM358EkfH/asLBs=;
 b=TGIyLVWFFxwjbNlWcFI2pgJvYAuAvJKSQ4IL6MOZbjUMNZvTaTX+VJMQGP8Hahv/b1
 QTCzk3XRuKPoXzsqronvFFqcyS3mShyz8k2gRnNXIevFl54MGlIEZpRhg8wbOgGEBN5O
 e2Lm0JYBbiUhJskecRbkkzIHtAwYqTi5WJSnAUCVYjR13/sBOjCzTbmQftJTgkE/JGmG
 VfcYQ1nYMlIj1puVU8l88I8aMMLlfSVqdczfkEPGyIxJovZDA3O0Pw9JkmcOpPWvbhk0
 wCSauC/EMuoMFG/xMZUGRmi/JlyUVezamlbUxUQssZ6ZI3Lr1Ia11kzhYeDx7/sMQWPv
 kcRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274586; x=1796879386;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=E7ulhpFVIgtQR32yVLk29Fg5IYxgHM358EkfH/asLBs=;
 b=kYsutvpxo++t8BAj4ViiOUz7agyrnq5h9Pncdv/er40iEMtT6YLCVTFvyQ/ZptCTet
 byNEaE0s9FXiPnQjZt0H6R+7m7+NwnGEZaYQxjWAM3nrCSySXy6o2HT4RNe/4XXTg7Dv
 fxyW16cgqsrd5LlSlDOQGyWRkdMHHbzX89SJaZH/00oD0Qzv3CXrwZZ1QL1/UJj0q5E1
 yPEsXhb2/0rhH5rgf17QSVYkC26+J6a8HJJxtGpKOsk0dEtW85VO2sVB950pCJxWi+R0
 av0Rwn5yDz2+0Yn3ZVKKQ2OKNVjaQis6pWZgpqq4EEoccG9ri5hmqg2FuijubTW/W44l
 uf7g==
X-Gm-Message-State: APuU4Z9VQs1ZgieLfNTh5zJtVni9oP4Z7V1pv5MeorGKLUe2xK7SpUne
 Rp7tHp7SqIWGSxPtNCrCoQNmvBgYcnqOeoZyTbnuVC1N0GUVbS59/7Bb
X-Gm-Gg: AZFdTZdhkMI3AIZ17c1tZ6FmKmpB+QjdIgfvC6PaIDW7FsdOdwLT+oOP2xOLnD65gl7
 C2f8RKP0RQE71BUXcIMjy5FLi6Evfk+eJwQMDmU4C8a47KEVhbLQQkwMyZrGC3Ty/EuwJS+3Fkr
 /tqju2Ul2Pak69btVlt5e82LHVFVyrwZqAZrqKVJYeIWX1cXHktq6xFiqlpMF2cUJVPdRctpmxN
 PqFi9PWW0Mda3yN8cvyMigJR31GXbA0M0ZTNOPQPWlQ1xdF9sohXdSks3PPfo0Jcb1y8axHgP2D
 H1MGlHenARYHH5ZMgEcAt9GpLywllWBCIePDarUvNJozpnuywRK1bzc64E7r6KS6I220Ih1djyq
 YaBsMSOpe6CQ682MvGJBk5XNXvNaoVzkz/NPV7etq/1Fg+A8r8wIJCdcQSVcGUjlw4h+QrzOo0I
 /s1LZo7fz1yrC5hn1Qch8fUMPPYdzJHUI8xi5A/c2/07fxrq5CdEAI6OF9x4iBh7WPqpNIae1Qz
 bbK7Yby24cpvGlEoKlVcfptbId4EnWRwemlPCD0LQ2Sx+3wLiG/TQA5N7rpxPt3jL2cfi0iIUtG
 Ntfp/nnBu/OW/zk08F+PYE5HwhUW+nPNsL42170HRGI2qHVJyz4AbXKf8AuIh46mx0UvFzluf8a
 IG9VZlpGam54KlPGZlhXZJd9FN6sdRys=
X-Received: by 2002:a17:90b:3c11:b0:3b0:9deb:d994 with SMTP id
 98e67ed59e1d1-3b41c97acb5mr41962071a91.64.1796274586166; 
 Wed, 02 Dec 2026 21:09:46 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm18063867a91.2.2026.12.02.21.09.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:09:45 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:09:43 +0000
Subject: [PATCH 2/4] hw/intc/pl190: Migrate from legacy_reset to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-arm-xilinx-v1-2-678098a4b557@gmail.com>
References: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
In-Reply-To: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1033.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert pl190 from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/pl190.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/pl190.c b/hw/intc/pl190.c
index d53292d15e..a903db421a 100644
--- a/hw/intc/pl190.c
+++ b/hw/intc/pl190.c
@@ -226,9 +226,9 @@ static const MemoryRegionOps pl190_ops = {
     .endianness = DEVICE_NATIVE_ENDIAN,
 };
 
-static void pl190_reset(DeviceState *d)
+static void pl190_hold_reset(Object *obj, ResetType type)
 {
-    PL190State *s = PL190(d);
+    PL190State *s = PL190(obj);
     int i;
 
     for (i = 0; i < 16; i++) {
@@ -276,8 +276,9 @@ static const VMStateDescription vmstate_pl190 = {
 static void pl190_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, pl190_reset);
+    rc->phases.hold = pl190_hold_reset;
     dc->vmsd = &vmstate_pl190;
 }
 

-- 
2.53.0


