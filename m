Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62606606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mmkbalkN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaWE-0003W9-TH; Fri, 18 Dec 2026 11:09:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV7-00010V-7e
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:17 -0500
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV5-0001NR-51
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:08 -0500
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so15275635e9.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610081; x=1798214881; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/Rpa2KPCDEBxNCflmEpuJYeXpFy53iygoDDJfMkG8dE=;
 b=mmkbalkNfxVZYv/KCq/nL+IIyfI75aoNMY83KOJQygBmbMBuYhP6TFZa9CfiycVf8k
 HLtr23fsdPwS/w4qqSWcn5g0+qJXiepAb+nf8quMgDI5lwb/n4bht289m/mrKaJ1JKfb
 vx+tqgcxELqvI6/LN513mn6FxD4UT75/yaC/8DaY/xmi06Q9ahtCgETTr+nfF97DXQcr
 3kpPbx4nsW0QSpvGuA0u/wnG8sYiuIXfwA2t+ZYL4aXiiyA3NXPhrlUyiAgxSLOqn4vQ
 L7Cyop+FcX1lRfDv0/+vjt5pNYDKCNV8wyEgZg7EMrn3m25A1uMFNf/fLiodBYLVMJRP
 fgTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610081; x=1798214881;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/Rpa2KPCDEBxNCflmEpuJYeXpFy53iygoDDJfMkG8dE=;
 b=wpq54WUVkG17rdztbJtc7rOR0z0u3bDJZr5rB7V7Q65XhkMchr6Xhwnnlj3/nEJwPG
 gpyQ5xhBn0ecHFUsZADASSBiWPD4FkARB3/SLzhh5AjMEHUQs3/blIt2TfYP06WvIYB6
 lzDvVIiuUsQxWaDv4oWee3vByMX8ffjnA8djzd6LCPaov2ulM944luPpNksgTXnvQejy
 Con8W1IjEkdAezRGZeMqe1tlQkzuhXV/lGBu4P/0GzglazU2fSYYVZEt3U1LCsnBD7Vl
 qJOXXdEyKwNVSjmyVxldXiQKUtdHYdfuTtyVT/3x9kQkE04UzDFsH9GEMj4f7w3CNtXO
 5cyQ==
X-Gm-Message-State: AB4q+uEiQtpW/TVZEdxUKCCjpuaksI2IswSrQqWo6s/zG/I7NlFwY8QH
 R5Meee+qJxSvMsMTbr90uB5USktvrVepPWlOCzPDbGCb8nWIFTAcQrojfY5xC1vgaTFUtQ2GKgh
 VbMYZJzs=
X-Gm-Gg: AZFdTZeN8cfWHEqd8uPxiFZ27Ivls88kU75QzlXH1NLtq/pCJU89+BblPhyADf08ZBX
 IFE7DCLnkzJoZ+DTXWixcVD98lG7bw9GPTPB4e1FildboixogV5SZWFwXdoYChcn+LOMqjvDKQD
 AZ0OyzvJ1Vj4yfioYvX9iHtJUbadAKQQ/lDa2f9/OOoj53H3weuoW/YUpjFwMAqy70rHqq6WVCs
 yqs6DegylkJn18xXmVP/4jj/5dqfhFpLuov+ae2R/AhDoD3EjV58Ukpm6b/2PEjEPjgRJbtX05N
 eVse9Db6byI2Opc74N+Bd/wVMGZWnR5tayBQyc4v7UZ89kani1juuXk6WVNsKV+H55Nvq/HLQe9
 ec3X2hyjvqsoWeRkkcYMqwq59OjyslfSxF1/bYKzm4b0brtOTKiild715thsJA6FLdm3+T68vHO
 GklPkp6Cva607lPikQV9Y/V57ZgsE5DF+cGAy6KjTyJo70TnLoeG1U/OT8rqBjpb5iRtJSCxl/C
 wqawexeuaGHXYgz6vPiK4QEUjYd4GHagABdOMARgrCS5v4MzEAP+u6PnYn/JLnvDakL69EyN4CF
 BKMAaVl7HGy0vo5RLNxAwBKoJbG2JnX5RcSZOlNzgBqwQDunQzR21pex1r1sRWtw4UyIBVOhffF
 qez558ONmzGOf3HrzI0DK92otQhxFZq4vaaGjmPmePR68h8HAVxg1hkYkZKuqLZtOVvGtpoi5Ls
 jE
X-Received: by 2002:a05:600c:8b74:b0:4bc:366c:3a34 with SMTP id
 5b1f17b1804b1-4bd9e0be438mr98333725e9.14.1797610080814; 
 Fri, 18 Dec 2026 08:08:00 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.00
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:00 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 24/42] hw/intc/arm_gic: Pass physical CPU id in
 gic_do_hyp_write()
Date: Fri, 18 Dec 2026 16:07:18 +0000
Message-ID: <20261218160736.656188-25-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Zhang <q1969730106@gmail.com>

gic_do_hyp_write() passes id + GIC_NCPU to gic_hyp_write(), even though
gic_hyp_write() expects a physical CPU index (0 .. GIC_NCPU - 1),
indexes s->h_hcr[cpu], s->h_apr[cpu], and s->h_lr[lr_idx][cpu] directly,
and computes vcpu = cpu + GIC_NCPU internally.

As a result, writes through processor-specific GICH windows offset into
the next list register (GICH_LR<n> lands in GICH_LR<n+1>) and access
other per-CPU GICH arrays out of bounds.

Pass id directly, matching gic_do_hyp_read().

Cc: qemu-stable@nongnu.org
Fixes: 527d296f5d236 ("intc/arm_gic: Implement the virtual interface registers")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5171
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
Message-id: 20261214062604.5171-1-q1969730106@gmail.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gic.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
index 0236f45c3d1..e15a48c2787 100644
--- a/hw/intc/arm_gic.c
+++ b/hw/intc/arm_gic.c
@@ -2054,7 +2054,7 @@ static MemTxResult gic_do_hyp_write(void *opaque, hwaddr addr,
     GICState *s = *backref;
     int id = (backref - s->backref);
 
-    return gic_hyp_write(s, id + GIC_NCPU, addr, value, attrs);
+    return gic_hyp_write(s, id, addr, value, attrs);
 
 }
 
-- 
2.43.0


