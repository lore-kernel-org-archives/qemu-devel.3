Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B3C606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RNiSilaa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8QO-0005EA-59; Mon, 14 Dec 2026 10:57:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8QD-0005Cm-1H
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:06 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8QB-0004ex-AN
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:04 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so34438055e9.3
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 07:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797263822; x=1797868622; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EpMHlxKApHQDsa+SdgAbKR9BfB03kX/4kqbnoZO+sWg=;
 b=RNiSilaa3s6LsofvVoV3kSfDo4eDVKHu27ZwRv640Qks+YD4T5kaIpGo0qICYgHbZ/
 ClQDMzu9HKPpoQwkWR52TSDNnt5qdQAQIp90RoSjyQGf5J/4mOx7DHNNexYnjxg9Rb5g
 o+ZAMhFy0URg5hJrbjcAtfOv5Sdz2c8c8PA5HLtRnKVrFUwyeBhh3SsCYydhltq6SmYo
 IcRpMejFy2M4xj4qPbY+FJD3B7GxicomMp+jh9ZXzLswZFepWMIBzBiT18yK7Ym76xh+
 LDn6/d31oiFfM7tf0ozNE/nw069oFwipYxOEHmwm09JBAaj9UfLfsuGBSdgFmmpGVTJK
 toOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797263822; x=1797868622;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EpMHlxKApHQDsa+SdgAbKR9BfB03kX/4kqbnoZO+sWg=;
 b=Uptd1T0BkrLyhfCkWoSxnpgkvDi8SsxDvB92lj4ZDkyMJMSwoZ6wW4lGh1JwRpkK5F
 uQijiPOpXxbp2KSd0sDRljFRzkewtxqrw4CeyS5b4uPo6RvUSy/zJdSqdWe7Fnd3q1H4
 GzLNQxYYv9VjdjoA+tQQrRhWNqqGSAoa3+RcC0yHJ5GiisMNfC+pjthm+5UMYBkyUys1
 x+KG/OTwHxjhihEhw9DbuMTiRPZqHyv95DKw2sBsW27y5DiGf3UHYkY+uDntwsknm7uv
 THD+V5ajXXEFv+BTS1KHMSparMShOYWvVJ5Ex0/KAe3vVwJk50MKErwbL0UhTGH5j3aA
 /dQA==
X-Gm-Message-State: APuU4Z/T3V2AD0hMrT/W1AamtEwD0ileRgpdSPALN5NZxnGH81UwV7d8
 E3PLl4AaHyOnYvco0mEXhnVRu9/YuDgJnCXcYtNcmplIlIahtdxg85eGKwnw/lim2tMrljAKRK+
 qQoLo
X-Gm-Gg: AZFdTZcWEotACWmsTLRb+AMgBwU6ivuBxrlrCZSkbSs4/9Da0WMJ7dBT4pYs40O4alO
 sXddFOeuGO8EA8AhcU87d5+wCzLiBqznRHVCplnd40sFPBL4ee2XjnqEMpfoegw5XE9SYEYu0Q3
 a384YHkfktpDlpujtSSWMDIs5llGIGCicWLHfZf4pIdv//SoDBuwXO1vk5A7njQ7ynQxURiSF+O
 ztfgwAKnH8GR2s+ptHPK6mrgKPacXwHh/JJFGEQE7M0C8t9L9G2dN4f+VSluB5vKqup003Fw3bW
 xjoUzfKkISJUEC7w8dwSlnwGBnIu80z3gnk0nimnHfHXrKF16KfVFE9tpFDh/v1AtN+40YsYh3f
 qk3mMdKmjIR7vyQ2/7VI7pLuuZhpyCU9qVxYegeLyRP7WGN34v3Hxt5RxRk2k6pRgj+7X5JbDiX
 JPnx2/ZA3eunhNenFim4XUZ/BAoyn8JSIIelU02mB4UrjwT8UpZsRuXKOt3UntkUN9SROBeW12O
 riJs80lX8LFQga/+BBq/XvuEDQEREehmmLnU8rRFT7s2rjp+/6LFcnldNiLc/Aco8cxmLwZhOqg
 jvhOzP8O8rUZaquup1sakeSe4kHU
X-Received: by 2002:a05:600c:a217:b0:4bc:3877:c85e with SMTP id
 5b1f17b1804b1-4bc3877cacemr84949955e9.4.1797263821760; 
 Mon, 14 Dec 2026 07:57:01 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae4e83sm324474745e9.3.2026.12.14.07.56.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:56:59 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 9D3725FCA8;
 Mon, 14 Dec 2026 15:56:56 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Cleber Rosa <crosa@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 John Snow <jsnow@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH v5 9/9] MAINTAINERS: add a section for AI agents
Date: Mon, 14 Dec 2026 15:56:55 +0000
Message-ID: <20261214155655.1750115-10-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214155655.1750115-1-alex.bennee@linaro.org>
References: <20261214155655.1750115-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x335.google.com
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

For completeness add a section to MAINTAINERS to catch changes should
we decide to merge this.

Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
Signed-off-by: Alex Bennée <alex.bennee@linaro.org>

---
v5
  - downgraded to Odd Fixes
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc43898..8eef75c3074 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4742,6 +4742,12 @@ M: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
 S: Maintained
 F: docs/
 
+AI agent guidance
+M: Alex Bennée <alex.bennee@linaro.org>
+S: Odd Fixes
+F: .agents/skills/
+F: AGENTS.md
+
 Build System
 ------------
 Meson
-- 
2.47.3


