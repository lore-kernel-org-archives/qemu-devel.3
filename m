Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D910606A327
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Yg08dcaa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYM3q-0004VK-3S; Tue, 01 Dec 2026 06:30:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM3o-0004UE-GC
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:30:12 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM3l-0000LC-1U
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:30:11 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so100982085e9.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 03:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796124607; x=1796729407; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bYl/Qv0npCXI1B7ezVkIEaP2SuNycC28Hntwy9cqgio=;
 b=Yg08dcaauTSIFqnoj25+qxHcLvIWd5hi1mf9d/TlsvW+AYDtKWYCLkuiIp29fgfucg
 Fsr70mUN8CRyw3kjPSOjOXCUy9LEQxGy/iKkZxFgkCzz5dnkcAD/Icl2XrPJVPL85xZS
 iPqG7CTthE7l+Khu9hGTgOSJP+HrcCVfeo/9opdf50NOPzgaQGieHg+LuzxEcPATLFqo
 IJqqmNQhCgFFSRL6OuXz2rlsEWVoiX6jPtTkhd6ooE7ZS/tbvu+b4o2QOSpeJvxplIZ+
 ZNi884lPS3O4NuaAEgFsBCoNHOuWMWMdu7RyNQcH/xyCHdTmYMvumNKkmR09CJ6bEqVs
 JMug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796124607; x=1796729407;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bYl/Qv0npCXI1B7ezVkIEaP2SuNycC28Hntwy9cqgio=;
 b=RedVmIoet7u1lI5B9RJ+auWd0nNdupmxPg59F/A3CceY2GHVIvGNZuQzsi6H9UORnI
 H7mZBSBIdXIfQt4e/pRcaVlkK+kgtCb3XmXKfUXBRCbm5bjew9/Nq9nXlz76EMGXIS18
 uGjBEFlYswNx/0m4Lp71TH8xqR+DU4VbdZbqC455pJC3ltoC63+kSaGZPMLAtByqndpn
 lHmEBBRQJZerehfDC7D6nsYgBBLrJalCYi/cRoD8eniPWuMETduOyHZ7hjiqIYsP2l9t
 5i9yPrdJ+GdFUaq1UKf44SEMLEKVXj9gggvsEaftAa/lytyJw65jfvSpiTiC0/+giIMX
 d2OA==
X-Gm-Message-State: APuU4Z92QGUm/pG6ahzTqA7mj+LongFMZGm6VF5YcIDVkCFdR96qkdR9
 Hws7ZUby9IaLRxv+RRV6ov8FP8lJKvk1gCnTIMzUQ8z+xMgxuwACO6tYgo09qexCtuI=
X-Gm-Gg: AZFdTZcj7ihQ+mmNM9HORyawVD0IJegmvnbaJ+EQ1l9BTpuOnnr5XtBgzg3zg2woyeN
 F1NSn7qh2EeFZwX//VkczB3qlvyV0diX9WTxi37cXQD57nCdJxnhS+zUcr+09o5Rwfjcws5h0JD
 m04upMBvwRikGhCZvQoSER9qM70G3h+HH04fxC1Y7e3irxkagXN2tuTNlox4YYDpDDuuvGK/5M8
 Rv+Cb8w/OxNKaWsMWFUOsYoZfJ5//mWnZYFZQTXXl3nHgs2VWv4G7mWBVX9dxOecL+eUlrqP0mp
 nc8llYBLjNueJljZA3ElhJ0a6N/3BPadN4Oo9iI6O5cCWiaWoUdQzpkoLG3wYQQxDxwNLDKqxJQ
 k7OWVe4EqCfKOubTzNQZY1R+81PoUug2+2L7sB2XHLqiBF7HefaTYe9gkIhjGWz7ueRvVg8LDVl
 6Sbr1rri+z0gndQKQ7zifbCuYHNQqEHLre2WO4O6tJuhBkGl3opff+D2a9Ld+Cj4ifkWB5Q6TTE
 WzDl/O0x+3TWQe3pY4GhxBTupvAOGx9veXqFrqgal3OUA5uE/RXd/dxh8bwZ1wIAzo6ZTCM+IGS
 DNH6qhJE9MH8kn9JstK5kZ/2p0UX
X-Received: by 2002:a05:600c:c8c:b0:4b7:6942:39bd with SMTP id
 5b1f17b1804b1-4bb88820e06mr736906675e9.26.1796124607332; 
 Tue, 01 Dec 2026 03:30:07 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbab390cf5sm582048355e9.7.2026.12.01.03.30.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:30:06 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 842EB5F915;
 Tue, 01 Dec 2026 11:30:05 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Aurelien Jarno <aurelien@aurel32.net>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Helge Deller <deller@gmx.de>,
 Chao Liu <chao.liu@processmission.com>, Weiwei Li <liwei1518@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-riscv@nongnu.org, qemu-s390x@nongnu.org,
 Brian Cain <brian.cain@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Song Gao <17746591750@163.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 qemu-arm@nongnu.org, Stafford Horne <shorne@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Yoshinori Sato <yoshinori.sato@nifty.com>, qemu-ppc@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Bibo Mao <maobibo@loongson.cn>, Xianglai Li <lixianglai@loongson.cn>,
 Laurent Vivier <laurent@vivier.eu>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Nicholas Piggin <npiggin@gmail.com>, Aleksandar Rikalo <arikalo@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Glenn Miles <milesg@linux.ibm.com>
Subject: [PATCH v2 1/6] meson: expose MESON_SOURCE_ROOT to scripts
Date: Tue,  1 Dec 2026 11:29:59 +0000
Message-ID: <20261201113005.394788-2-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201113005.394788-1-alex.bennee@linaro.org>
References: <20261201113005.394788-1-alex.bennee@linaro.org>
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
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If we are mandating using the ./run wrapper when calling scripts we
should also expose the source root to save scripts having to jump
hoops to find it.

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 meson.build | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meson.build b/meson.build
index f8dd3926dd8..a74e82222c9 100644
--- a/meson.build
+++ b/meson.build
@@ -3501,6 +3501,7 @@ config_host_h = configure_file(output: 'config-host.h', configuration: config_ho
 genh += config_host_h
 
 devenv = environment()
+devenv.set('MESON_SOURCE_ROOT', meson.project_source_root())
 devenv.set('MESON_BUILD_ROOT', meson.project_build_root())
 devenv.set('VIRTUAL_ENV', meson.project_build_root() / 'pyvenv')
 devenv.prepend('PATH', meson.project_build_root() / 'pyvenv'/ 'bin')
-- 
2.47.3


