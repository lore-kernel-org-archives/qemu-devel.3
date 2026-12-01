Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90B2606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ti+Tgl+e
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPbk-00065X-OE; Tue, 01 Dec 2026 10:17:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPbK-0005rI-Lx
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:17:04 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPbC-0003fz-JU
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:16:57 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so5506139a91.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796138210; x=1796743010; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sB6nuS0p5CDP90lXeFu7UbX0aaear1+sgBz918qrQPM=;
 b=ti+Tgl+eaXmz4S2HeszhKWE7PdHDR9Hcnk/uZJDPPehos/0kJZq8Htogzn+66hQfoc
 AjbChNN0p0rWZeXolxlD6+frSENHaw8Ponqbd1QpivNCBsEFttfURJLBaRO9fRwNbe9e
 R15z1BbWmzxeMsbWDFnAWK1ssJl1e+rhrejyJx0ixOFBMUYFI1ylIo7w2hZDI1sWmDve
 xbMBITYQvBnl9qxCq9evcSg5tyw5EFmlo1mp7P45sA6/iSVFWTFsFKmBXbUizAHyAhW6
 wfBCMMg8dHzCpJ0uoTLw6+4Rd59yfi+DMimbvSWeK8xrmM/O/vsaawsJYKB8XL/egaeq
 MKAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138210; x=1796743010;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sB6nuS0p5CDP90lXeFu7UbX0aaear1+sgBz918qrQPM=;
 b=eCU2Dj1GdrhIeO8c++Q4vEh0oL67c7JWXo1qaI9uqNBbMqvxn4YyNUgql9qm3VPsBC
 L5sRtQbND9uJDiJ15JAAFnRLV5WPzsK2O5SPANLOzQsChuS7bTATe9s8QIaGuD3vwK+5
 JvcgR9ow0IxgoHi9fZvSyANhDWbtDCEofq+pSpDnQ4aQdGHitfle0ge9Cs6em7p1j3xD
 mFkUki+Ipp6F1/nZbEzVvduLp/kdPNPNlejCkKTedwruwqutOFazRKgBBxto6Xxg2DeH
 AgCIBzexUtv9qiRByEMp389TH3TmS8usk72q/dq9Oq8fzLGYfsLDuxp4qGwLTKntQXRE
 kRHA==
X-Gm-Message-State: APuU4Z8VdIEegOZmI56ubE/N0RHtLZ9O8jKKSbGMe4BS3fRVQIJFJMS5
 6z8k/OK9Z+nH7NhRhRVIiegpSc0iTTwYf+vMzWvOUz4vZuW6c8Q6+2Ca
X-Gm-Gg: AZFdTZdosPg4rBb/5q2jWHzFq21EVR6JVWEFxMEOdpbGrXZcoNhNvvQJejzPFCEaApr
 baQKjIIa3GPd++QuVW6rC//U48UQ1npVElVYb0xxmf8DdgZi3pMI7x8i0qn+D/cMzzN9hJEK7wk
 Khw3msBUl6L6DSWQr9HVKu6blldwUdmLfmSy7MP4yMdKyF9lMNg432UgAjJc+uUSuhJiyXRc4nj
 Acb26GLWVh7BQiF2xUR0O+b48/x1CB0r7MKgLrVQJDkrV5sBFvofJjb+rowj/wxINYqdpM85U83
 bot2olwkd7w3UlPo/JZu/m5VK16eZiNib8vVoGBv83ySENvecbgVxWQROQwOOSl7wwm6W42nqym
 Cjxg9JwQxkl5tZkZiA3KT7S+zddjPfYz86WAEFDd6OZFW6bvOYKJ0/uobz/pkMbwSeKNKvAHfRO
 3zu6V4BHG2R+/jrRJpsx9BNhDkvB5mEWEQhZzBXhXrC3lou2afSAqD+y8BWSChiLp2mAjeEcIG9
 5EasQIt5R03V7YgXoVL75mbr/1LcFJn3YCHYH1EdFHYxCN3rS4UTPLGS52G1ka8KfXfJIwnAe4S
 kP/n/LsyD/nNqyf0NGBOnfFTRuqwD7F9plb22iCmajDktyUK/q57C1ykhnWGVp9m20fUucOHmQV
 Faff6oEGpSPpYHkus4tc5SrIbMaCjZkk=
X-Received: by 2002:a17:90b:5543:b0:3a4:f75d:d194 with SMTP id
 98e67ed59e1d1-3b41caeca54mr36848915a91.36.1796138210409; 
 Tue, 01 Dec 2026 07:16:50 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b4b0f482bdsm42865699a91.14.2026.12.01.07.16.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:16:49 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:16:48 +0000
Subject: [PATCH 1/3] hw/sensor/dps310: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-sensor-resettable-v1-1-497c3be8ae80@gmail.com>
References: <20261201-sensor-resettable-v1-0-497c3be8ae80@gmail.com>
In-Reply-To: <20261201-sensor-resettable-v1-0-497c3be8ae80@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1036.google.com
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
dps310_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sensor/dps310.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sensor/dps310.c b/hw/sensor/dps310.c
index bcf6154..8dce3bf 100644
--- a/hw/sensor/dps310.c
+++ b/hw/sensor/dps310.c
@@ -56,9 +56,9 @@ typedef struct DPS310State {
 #define DPS310_COEF_LAST        0x21
 #define DPS310_COEF_SRC         0x28
 
-static void dps310_reset(DeviceState *dev)
+static void dps310_reset_hold(Object *obj, ResetType type)
 {
-    DPS310State *s = DPS310(dev);
+    DPS310State *s = DPS310(obj);
 
     static const uint8_t regs_reset_state[sizeof(s->regs)] = {
         0xfe, 0x2f, 0xee, 0x02, 0x69, 0xa6, 0x00, 0x80, 0xc7, 0x00, 0x00, 0x00,
@@ -201,11 +201,12 @@ static void dps310_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     I2CSlaveClass *k = I2C_SLAVE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->event = dps310_event;
     k->recv = dps310_rx;
     k->send = dps310_tx;
-    device_class_set_legacy_reset(dc, dps310_reset);
+    rc->phases.hold = dps310_reset_hold;
     dc->vmsd = &vmstate_dps310;
 }
 

-- 
2.53.0


