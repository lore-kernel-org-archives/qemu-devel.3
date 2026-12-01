Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FF5606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVTcvhH8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQ16-0006aG-Gk; Tue, 01 Dec 2026 10:43:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQ0p-0006Vv-Jd
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:43:24 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQ0m-00052R-1b
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:43:22 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-cdba1bbde0bso4696476a12.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796139798; x=1796744598; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iInWyNLF+7MSmqokaYndIMiOCI2NLKW2IA8ppwFiSnk=;
 b=DVTcvhH8cEUlUYvId5J79YSKteKyirJbSFWBPFIkWrKj1t6ofRBrsrES6A3vGw+ZUR
 bU43SeY8iEYnSR3M6wZe5gbuZHrCUID/tH+Vfy0Fum9jO0V6oHrnq/44tHW011yMAPoN
 947SEQ55edA5A4CsaF7y0fb5sLkAX5B7juFGzwGSaG3fZ0brMMbou7LjJXzbhcUkhf1c
 LbDT9IrmaN88odao9B3nMGjLrr3egUl5QJKFwMOAZPw/09QoiByagpGdst6MrhdOXm0D
 e+lxwmHhDy6NuL5w03vl0dQeP0gYwkQh1W1tJvN6gyEzef0dwF4rENotcPF1Hz2njk1q
 Npjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796139798; x=1796744598;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iInWyNLF+7MSmqokaYndIMiOCI2NLKW2IA8ppwFiSnk=;
 b=ZJBA402/9DaIVewEioO6vw+PhaJjH3KNtNBBBWV7tM1yS9HOJI2i9BtqU158mMZvMQ
 SegzzfHCfA0tH1V0o93rrLvTqLpxn5/ZvAGEgggrhZaoHiDSW9Sqb69tF0Arcj/iu2Z4
 wWoS73MgJ0eySCGuzMwAjSvYHGU54noEV4I8vsH9CiIPDPR3AzgTYN13lj+5Y6Nl4BoH
 rUxy/Bi1x/DwWxaLEGzH+dGgIqIfgLO0nY5wPuyfXbh/aXe7rS2c7eOleFK/v9TSPG8u
 ACjQX+h0NA2ZeUYke9UI9mrFoh03rFb2GO9XJNp66aZGi+Zs9l887uxfu/G2ejLQYUIu
 lrMQ==
X-Gm-Message-State: APuU4Z/zRrCCCcMg/9EDmDb7khOnXMROGk0uME3jAk2PZHJBXbC6JpqE
 b7atk37UT+rejI7lpJEw3UwESyw/PpcApWXJ///7QGrwr30IlfEzXIT3qUTnQdei
X-Gm-Gg: AZFdTZchwnXcp1Pww67HGN/azNDZ0hkfk/yiRfGmCpCHY/gRiR/ISEN7TynVjufM4rz
 KfhyA5l1s9wftWNhDW69bRLf34IHpdTMDK6dJogG9BPQwPb5hVft+9PAlD8FUr2lDtLhLiTcV2m
 Ik5lY4v2y4vAfCUIWMj17AJFAMOOT3Dd9NnppptUgZ6bR2QeZdfj88pTvC4zqo/sE72hfBiff25
 8gkfgc3jti2kOrio4iiO8pHCDotByfKOP6tE1y0SbXWRueMM62mPVMUylXm51CWOJBWLyTh9K/W
 hNjzKB7UbHCx15BWxlbxjyOIvm35rP9Ctpphn/vqoEbg0uXhfiwWXESdavV96QE8g/RNRHrS51Q
 3i+63ElLvxJCRfAYZkKsd1dORlUEPj5MzVyQbPIlj0mK12MATn2dRE2AEQbk7znQG54GQk82cET
 rMSYAWEUL4FZIyXiddsYNuTZz3iIjc3O72aIXfuVHFl1nOEzsOSoJxMiDeKVplJrDqvkEmNoPwg
 9pbE68zA7RoX75RNDvV2q3gQKS9wICvautSLKXV+Z9yuub9K04N79u249u9JqBv9Vyo3tX0Rc+m
 h3pU/y09AtmDLzmyWsXmD2TVT/vBVA62tKtQWp8HAU6hDtrMFjZXPocU6G7g8KvrF9ooHwiNHQd
 zACSpJ5avw8KQB96KY2Gp7oKZZ2XFxMw=
X-Received: by 2002:a17:90b:5109:b0:3ac:97bc:4c98 with SMTP id
 98e67ed59e1d1-3b41c9bc501mr35817063a91.64.1796139798153; 
 Tue, 01 Dec 2026 07:43:18 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cea7c29sm20100069a12.1.2026.12.01.07.43.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:43:17 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:43:13 +0000
Subject: [PATCH 2/3] hw/m68k/mcf_intc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-m68k-resettable-v1-2-53dca9f2a7b8@gmail.com>
References: <20261201-m68k-resettable-v1-0-53dca9f2a7b8@gmail.com>
In-Reply-To: <20261201-m68k-resettable-v1-0-53dca9f2a7b8@gmail.com>
To: qemu-devel@nongnu.org
Cc: Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52d.google.com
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
mcf_intc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/m68k/mcf_intc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/m68k/mcf_intc.c b/hw/m68k/mcf_intc.c
index e8d3bd9..4418396 100644
--- a/hw/m68k/mcf_intc.c
+++ b/hw/m68k/mcf_intc.c
@@ -151,9 +151,9 @@ static void mcf_intc_set_irq(void *opaque, int irq, int level)
     mcf_intc_update(s);
 }
 
-static void mcf_intc_reset(DeviceState *dev)
+static void mcf_intc_reset_hold(Object *obj, ResetType type)
 {
-    mcf_intc_state *s = MCF_INTC(dev);
+    mcf_intc_state *s = MCF_INTC(obj);
 
     s->imr = ~0ull;
     s->ipr = 0;
@@ -186,10 +186,11 @@ static const Property mcf_intc_properties[] = {
 static void mcf_intc_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     device_class_set_props(dc, mcf_intc_properties);
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
-    device_class_set_legacy_reset(dc, mcf_intc_reset);
+    rc->phases.hold = mcf_intc_reset_hold;
 }
 
 static const TypeInfo mcf_intc_gate_info = {

-- 
2.53.0


