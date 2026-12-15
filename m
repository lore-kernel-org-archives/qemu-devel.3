Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45507606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AknXUSik
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSK3-0003uF-EP; Tue, 15 Dec 2026 08:12:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJq-0003lV-AI
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:11:50 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJn-0002HI-7J
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:11:49 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bc1c8e8e73so4899425e9.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 05:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797340305; x=1797945105; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i4kGyypo9szfeykU7birAl6t3Bp0A6Xx1QJmFvFvi9s=;
 b=AknXUSikBRD6M7TPofSUe46KOFPJdjSwluAgVrJ5Gy4LDUTPYMb3+LNi1CuCEK4XUe
 tBFZcg6gEm7vAxXIbPpCjcB15+3yTDaNcw131US7Dd5FeVo7aF21ujfdvI7DrssCUDsO
 VlL4BHXrcxFKRLSiz2uvSO7y0zbaCi4dD/OtUX51SAab1M5LW5qoRqFh+csNGfbO0g2h
 XMOasHD31YPgzBZOVGo6cUY4wi+izwMm7+pzmTA8oYH4C1GPcFa+b8NmP6IutyQ8cew1
 EQ1i9tzigGNlm54E4mChb1WoR215T8E/B/i96nKh3i/uIl1pSO+nZShutM/9drdOUxTb
 QKzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340305; x=1797945105;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=i4kGyypo9szfeykU7birAl6t3Bp0A6Xx1QJmFvFvi9s=;
 b=AYQh5Ngvl2iiGxp9eTOxo5oWQjieh7QuO7dQTnxgtqzqdlTqPA6Qa0rlNCLHix2wLQ
 +xvVOuRBWpFW3zExfdrcEpdSCaTuDz8AC78xn7vDgHuPUCzdCWE+stPoR/h3QD3ONHoK
 ABh81FU4d92opevLfqRobYEL5HHbcusO233GtDuWQYmuE6CA+oBo4FxBq+6S1TyFNa6m
 cbCf3cRDNS90HEb7HWNQHlXsVHxQ8ZjPiBxfQcGYrpd+Vx9JChhPkQbiBob2am4LlwoX
 QqtC9DJ3Yllk2emmrOuBba/2l6Du3m7LSPiva4Jt3BPmPr9Y4J5u2g7mkWVIPCmZiXOq
 Kcvg==
X-Gm-Message-State: AB4q+uEYZzns35kp8sL1UtZIdahT3WAzhc8iVWIK1Jda8AC6DJKgJhty
 1Bj07aqdikAga4pgjc/kKfniPOBH99e6lVbSv1rMhltwmfbSqNE2YdlxMxH8QA6Z7gZr/269y8e
 iSfU0CMg=
X-Gm-Gg: AZFdTZcH1BDj/DonqSeHY3KEG5iwkmRCCdNNYFZ0hTCGJqyKYB499a4ZO8AsNUEgN8d
 6ipl9Y78U6Am2iFQ6vUe1/MWmkvJJAzZROzfk4tjqYaE4jpBsb36FNCHUKnbyCQRDP2RPxw23id
 SPAvN5XxYJ4x81PISUNHMIYZj35SgPaOtbh1YGcqLKXjMMDOYi6+ON2lTYT+X23ioKZnxJaV368
 IWrBxbbbPOE7trzF06K8Eq4x1Oew/SYL5/N5yvNtMyyvwYue17BW6t85E7UExFpIyGTroGpYTnq
 LbtWb+mPEtvi4XGi7SteBccAiCWFl89tD1Dea84o809WngzPCve13pi2MuyPNLSHCVqT9BDPWXr
 YzHXXM2NC0akFpBWujGeY1M6HiQYNiURT5Daf3mmJjVcZen2Jc36sMBKkm7i1OF1T+h8vNqcmUG
 0R167RWIfSrV+aO0qErgb9iV5fAOohGKlKyaMd+WNUBTiX9DMl2ucG3OULTkiNuhwaQV4yFzXsu
 SMtYTDtItBA5+GQzqdDyPTc+sa/WtrESAJBmcqWOEwlLrDgGLSDktbuGO+1mLCKn0i5kWl6r5t1
 VGXDdl98DKn+OEj6znQpXDpGigwFLbgv5vpgx6EK44seHa3Vs6aIiHx0RXqhWbXxFjh7Jj8JWrB
 fOOQqb2gdDJcn7yL6KLM+xXc3IzCj4rSutwmfkXat+x9TwAX39o2gvT5pK/cQAhj4Tkht42hykz
 D7ege88K4zk/UuASCBQ7GpKLK9G/kwSnVOPMYzpevVl314sS1r/94=
X-Received: by 2002:a05:600c:37c9:b0:4bb:e306:b046 with SMTP id
 5b1f17b1804b1-4bd8c4fbe41mr31790615e9.27.1797340305377; 
 Tue, 15 Dec 2026 05:11:45 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm45105065e9.5.2026.12.15.05.11.44
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 05:11:44 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 1/8] chardev: qemu_chr_write_buffer: return 0 on EAGAIN
Date: Tue, 15 Dec 2026 14:11:34 +0100
Message-ID: <20261215131141.45430-2-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
References: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x32c.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In the specific case of an EAGAIN, 0 bytes are written but
that's a transient expected state instead of a failure.

So in that case, return 0 as the count of bytes written.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 chardev/char.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/chardev/char.c b/chardev/char.c
index 972550ba1f..57609690c7 100644
--- a/chardev/char.c
+++ b/chardev/char.c
@@ -142,6 +142,21 @@ static void qemu_chr_write_log(Chardev *s, const uint8_t *buf, size_t len)
     }
 }
 
+/*
+ * qemu_chr_write_buffer
+ *
+ * @s: char device
+ * @buf: Buffer to be read
+ * @len: length of @buf
+ * @offset: Offset
+ * @write_all: Retry until the write is complete.
+ *
+ * This function returns a negative number in case
+ * of an error, or the number of bytes written otherwise.
+ *
+ * EAGAIN isn't considered as an error, but as a write
+ * of 0 bytes.
+ */
 static int qemu_chr_write_buffer(Chardev *s,
                                  const uint8_t *buf, int len,
                                  int *offset, bool write_all)
@@ -164,6 +179,9 @@ static int qemu_chr_write_buffer(Chardev *s,
         }
 
         if (res <= 0) {
+            if (errno == EAGAIN) {
+                res = 0;
+            }
             break;
         }
 
-- 
2.54.0 (Apple Git-157)


