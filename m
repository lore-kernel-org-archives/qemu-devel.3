Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B53606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Kp3LrfXK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaVf-0001aM-NR; Fri, 18 Dec 2026 11:08:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV6-00010T-VB
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:17 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV5-0001TJ-3l
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:08 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bd86ee2b3cso16176705e9.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610082; x=1798214882; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=VVbtt5qUztFjJIrCWR9U5ZCIgUl0JE9lucXLL6wjDXg=;
 b=Kp3LrfXKE8tWGoQGzUVAt/TZOm4x2FSLu9V341r+UPzMY5mq6AHGM9r+cROI6qYy98
 KQCqohkZ4yUw6WU2hw+POxsujOsBAI+Bc0lX1cQDOzDX2Zs6VDHQY/qnL+6BYHRJWr7e
 KDbsyo9hGyxVyKXOe3+K96LwwrOIV6i/wrzWkMPgkZwUMddvqTIMQrpP7QtoMi09wIMd
 28aOInyfJBk8cgWkPS3xP0/GrjTfdwoJzqgnD2WHfHRd0WNqd9AYbYwg4aPWGsBDvifd
 oW3IV1bpSd25AvDXaRG766o5CFXjxTdMXY49LEAOLz+3K1PYcswEJGFzzqJWhywQBf1Y
 097w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610082; x=1798214882;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=VVbtt5qUztFjJIrCWR9U5ZCIgUl0JE9lucXLL6wjDXg=;
 b=Vb6+eWogtyvp6ACCPAHMdw1FWpsDJ1l7TMFlipUwueQTQCfhNTNHRn4AChJ1IXAeKp
 z7A+IuKGkg7tc4MiDUzU6dMJcyUvVIhJbheSwiAn6lmUrj+xSgiDnyL6faDWRfxjZy7k
 C28OEvjKP6aoYoi+OP0yr61fxpXO7lQ3s3EyGK4fJ6LnbI5uCO3mGL3lZMlMkCFiWdiO
 zr0eQPqwNeH/F93w8kKqZ3L2/mOld/QJHDwL1P+FhaU8J2IArnUBjSeQuXtIHTYyy0LF
 F3j0E+uEiIdjINo5a61/UD9hUvci0AT2pPo8FylgDUqf7a7uZOChV1qoql49ct2yWQcT
 BjWA==
X-Gm-Message-State: AB4q+uHInQEzJ02mwb8mK4g65mtXZ36aWuYpbtmGI7R/HicANeQa5iND
 kPsmXeNHzFKgcXaWVIJFU9VmisAf11A4s/oWC7l6Ugfs5BtjrfHV7pVbREMdwUqWgE3NbybPj/w
 pXxawvXU=
X-Gm-Gg: AZFdTZcLJgZ0IKCQUCpZGuIz+ylcjgdP3stZ/UO52L7eQJ9fem25cFr26Dd4gPK82Ml
 amrQxvmL5L2prgxy4byIlyU4n/rupqVtm86IRJbnLorYqn+eRmVTwamk9lR7jk5bmTWOZUJ29mW
 yZszSMaZSvPI0mB79G0oJbhZBTzIoGVTJ6wBxc9IzBp+u2q2aUJcMWjbT/7YwJKZX3/mL6EyI5Y
 z/4Te49fUkX5WtvhRYNKpfFU3I/faDA4ge03/mPmW++cyIIsk0lFQxt06Jg8pgmqrq4ITQoDVzf
 kI+Lsgbk9xJQtlJ4cLl3zaBhqMteJmZ3a9mP3dIxlTFSvnb8ip8rDViInWRFFRahfXZUp/dQpNQ
 S6c0SOVL1zKgXhzNQWd9FqNpvof/f0+C0F7QMMh6THopQduN+iBfMJC8TUUnmuxKMVRltyWStn7
 hEQAWfxJPJ7Ny7FmIZcVWAemmYfSr9E3vWg8dIhV02/FlfdK0C0UqV1SUzwe85NfmymKn8VDx1O
 dnYohGqZelhaboLmobxIF2aHRe3EgHsj85JiXbSfTdbIGm1m5g8Oh710IzxjrLnmj5ok7vp9Oyl
 A1eeeEiP3U58iaZ6dnG0sLV4BktAsN3Q6qUjLe5wwA8lgyyXxHD6lgyugYbDU+A8ybPXheTX5Ab
 1tm9/p0zgPZiwZKpdKToR4XZW40DAXZWIZ/NQYPlPsKqcMpKpOu2awnw=
X-Received: by 2002:a05:600c:3b9e:b0:4bb:5345:606b with SMTP id
 5b1f17b1804b1-4bd9e1268ebmr110712745e9.31.1797610081695; 
 Fri, 18 Dec 2026 08:08:01 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.00
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:01 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 25/42] hw/arm/smmuv3: Fix ATC invalidation command checks
Date: Fri, 18 Dec 2026 16:07:19 +0000
Message-ID: <20261218160736.656188-26-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x336.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tao Tang <tangtao1634@phytium.com.cn>

Report CERROR_ILL for CMD_ATC_INV when SMMU_IDR0.ATS is zero, before
checking the target SID or whether the SMMU is enabled.

When ATS is advertised, ignore the command if SMMUEN is clear, as
required by IHI 0070G.b, section 4.5.1.

Fixes: dadd1a0809b1 ("hw/arm/smmuv3: Queue helpers")
Fixes: f7f5013a55a3 ("hw/arm/smmuv3-accel: Add support for ATS")
Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
Reviewed-by: Mostafa Saleh <smostafa@google.com>
Reviewed-by: Eric Auger <eric.auger@redhat.com>
Message-id: 20261215034315.2845346-2-tangtao1634@phytium.com.cn
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/arm/smmuv3.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
index 2a9721b87e7..62773995388 100644
--- a/hw/arm/smmuv3.c
+++ b/hw/arm/smmuv3.c
@@ -1542,9 +1542,19 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp)
             break;
         case SMMU_CMD_ATC_INV:
         {
-            SMMUDevice *sdev = smmu_find_sdev(bs, CMD_SID(&cmd));
+            SMMUDevice *sdev;
 
-            if (!sdev || !smmuv3_ats_enabled(s)) {
+            if (!smmuv3_ats_enabled(s)) {
+                cmd_error = SMMU_CERROR_ILL;
+                break;
+            }
+
+            if (!smmu_enabled(s)) {
+                break;
+            }
+
+            sdev = smmu_find_sdev(bs, CMD_SID(&cmd));
+            if (!sdev) {
                 trace_smmuv3_unhandled_cmd(type);
                 break;
             }
-- 
2.43.0


