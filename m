Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD40606A335
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 02:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exig1BX/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb78p-00009g-NQ; Tue, 08 Dec 2026 21:10:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <joel.stan@gmail.com>)
 id 1xb78m-00009I-9r
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:10:44 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <joel.stan@gmail.com>)
 id 1xb78k-0004AJ-Iq
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:10:44 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8d9a1df134eso242201b3a.2
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 18:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796782241; x=1797387041; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1dbPd6yBKTw0ubi0weoTNpI3aGZ13zLH8sC7c10Is0w=;
 b=exig1BX/fUPq7ekUQtZsQgKa4T62ouvemh9rBqI0fOtNoYJeU7YvMLmhtBvaunO02t
 OfV0JwVnLbGMTfRHJSDJN99YScVuK4y2vnhsJYd6cS6OAMx/h5oJcAQgKvOyMPnjrACB
 fkg9uzkb/4imdIMSc7Dvpog0GqGPSyvizHGTBUT+ahnP+FeYPzrkeKKU7Ycj1Q7m5oZK
 B6LP8cgiet3B631XTNTg+L7JSMyrHdHs0hN3e4yKR63PHQBpfuFaTexBCB1nb90TG0Yz
 mKGnb7rPh7/dKmzr48KLZOVaUDbxWdhs7RGXvnQP+K354PugasmMiYAcCULZWinQg8tx
 I/0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796782241; x=1797387041;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1dbPd6yBKTw0ubi0weoTNpI3aGZ13zLH8sC7c10Is0w=;
 b=Scph5mXqJd7QZ9ifJd2JCPQbfJ3ZKV+T02lnxWLyMBUwu/2N28cuRr+FMWjHXBUwOb
 URqvhY873MWUGcWqbdKEnLajF+lcq/iaK4AB7RFKhGoOZjOpgrUE8c+cMK6uCJd4lNg+
 DkLzYNRVq32EuCUgb2lar7u9edfjPQpsGZMsQ5C97zGLc9luUnynInnG2ysmu0OWUKfh
 riYO3Lzjte7PgFY5jEqYjlcBbxZ4qXhtL+m7roEAONkXoLTsR14lL0nk0yFD4WWtOs7E
 4v0jmpvfoSPrLJXIQVzsItWKJkr5MFyQlkaUywReM1w7RIMuSwneL7NMmmenTBvl5HQi
 CBHA==
X-Forwarded-Encrypted: i=1;
 AL+hErHvBaLt8ZGKhUwDxMAKWeRT+lHm2XLJGwwTWhG7Pj6BOuUalS4/5uHFOWB9VZ/kSGTqfEYxGmdD3/Bm@nongnu.org
X-Gm-Message-State: AB4q+uGzHRg9pcRVki16Z97+A4Uh6D2eZ9fkqAMcOmmSAvza8ekwkXVc
 W3lRvL2gATbYOk6AOx5ieLBIiWhkyYOf3d8AkmKJdAj1uFniK0uJ8gw3
X-Gm-Gg: AZFdTZffrzzgw8DnwB8Bs/eBVFm/RMTGgdpF2JDxTn64JKouL0IPNg9r/MrUZI1DANc
 ide3jGsI1Uvq8hV/dZU1RTcqOUdJYZkPUfNWvFgZwmIehZajm4SbTYC1l6NdET8P0WdUn1sW7fb
 2GfFQt/o3WDcaXmzVFucQB5e2RU0/ze9IBrZFNSXcenYv7SBKw+AzauqoKVDmxtuwUG5wM3NehV
 s7hnunqe/+u2DASuS+5co42EZqm79H13hRlN7fctzPd27ewuzfAvoun/NNl04tYNot6vkaZl1RF
 qPJ7Qm+rwXldiZAqVwziuWX1a/MWxdFHReNmDxAQkLgjArFX0pj+xpLZSqFgDrdqNvAr7dss04n
 Lzx1oB275zkTxECzc5P+kdBezbMCK8uykzjPqjBsGVwiSHmYy6nTfWg48zNht1q2/szbydZ5PnY
 NZ/HqAlUWaW38gX0770mGEHv0Hwz1MJdXFgj+3KV9yzyUk6DEOhzqW/o+EOKBFjEmbbmCtbYtT1
 mFx/MlTvnu5MbCtUsV+wsikmy83JcBe/ssRWSBgqzQc2mKm6JjHx0lC4LGgDobk0jCnePzB/bLU
 VWENta3sVGL2pelUGCGP0lImW0Z1v/img5skE/RdnCs1hyvsXeuy91yRd+o2omGwPFzaMKetCJB
 oSUdPtJHj32Sdes00Ijj+Y6JhDDOvywmXXQ3oVowTI+VuErywEyyF/W+osQen+MGw6H43jnVHet
 Z+fltmJK+DMQ==
X-Received: by 2002:a17:90b:1dc1:b0:3b3:fd13:683d with SMTP id
 98e67ed59e1d1-3b86f71173bmr1407675a91.55.1796782240881; 
 Tue, 08 Dec 2026 18:10:40 -0800 (PST)
Received: from donnager-debian.. ([101.185.117.142])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b870b0e5a0sm1425618a91.17.2026.12.08.18.10.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 18:10:40 -0800 (PST)
From: Joel Stanley <joel@jms.id.au>
To: Chris Rauer <crauer@google.com>,
	Alano Song <alanosong@163.com>
Cc: Alistair Francis <alistair.francis@wdc.com>, qemu-devel@nongnu.org,
 Corey Minyard <cminyard@mvista.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Subject: [PATCH 1/2] hw/i2c/designware: Let qbus name i2c buses
Date: Wed,  9 Dec 2026 12:40:24 +1030
Message-ID: <20261209021026.11731-2-joel@jms.id.au>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209021026.11731-1-joel@jms.id.au>
References: <20261209021026.11731-1-joel@jms.id.au>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=joel.stan@gmail.com; helo=mail-pf1-x431.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FORGED_FROMDOMAIN=0.001,
 FREEMAIL_FROM=0.001, HEADER_FROM_DIFFERENT_DOMAINS=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently all buses are given the name "i2c-bus". On the command line
the last bus added wins, making it impossible to refer to other buses.

Instead pass NULL and qbus will give them a unique name, numbered in the
order they are registered.

Fixes: 8dd2e138bec7 ("hw/i2c: Add DesignWare I2C Controller")
Signed-off-by: Joel Stanley <joel@jms.id.au>
---
 hw/i2c/designware_i2c.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/i2c/designware_i2c.c b/hw/i2c/designware_i2c.c
index daa9714cb7..4aa4e01d32 100644
--- a/hw/i2c/designware_i2c.c
+++ b/hw/i2c/designware_i2c.c
@@ -697,7 +697,7 @@ static void designware_i2c_instance_init(Object *obj)
 
     fifo8_create(&s->rx_fifo, DESIGNWARE_I2C_RX_FIFO_SIZE);
 
-    s->bus = i2c_init_bus(DEVICE(s), "i2c-bus");
+    s->bus = i2c_init_bus(DEVICE(s), NULL);
 
     memory_region_init(&s->iomem, obj, TYPE_DESIGNWARE_I2C, 4 * KiB);
     reg_array = register_init_block32(DEVICE(obj), designware_i2c_regs_info,
-- 
2.56.1


