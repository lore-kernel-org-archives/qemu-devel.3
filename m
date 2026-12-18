Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0CE606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZKcz1krg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaV3-0000yl-Ts; Fri, 18 Dec 2026 11:08:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUk-0000sC-Q2
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:46 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUj-0007u3-4i
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:46 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bc36889656so13983095e9.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610063; x=1798214863; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=VKp74KUHrpwEBrB1T5bQFhM4a6lZ9+GUK6ZC/7/YSMo=;
 b=ZKcz1krg5gfcxa3nZmPn1Hx6XFMIhWRM3gXH2hYyohqO1V3l5kdwlOsclwIKU43RAm
 TZOrvPDEI/Iuun6M3JCNMLI55Enmmr32Fq0Uci2yWkGVzk7uhF/0NPu8lwXBs0w0HRM9
 IpFeFMTzueZOTYFI72r4mr5fN2QkDs1TQfp7KdAaGXe8xaQTrvzflyphtt3qG+MuKT0x
 v749eH82xCoqyGRrvzUgpb0SWPYfbEjiDwEuP3M6p+XBWZJZtl5NSz45orya8OLavSLX
 6KxnjBEUxUGZWgUVhZCuRinXcJSpfbqeqwCvS6jpcUUIJEGCdXMosnhlqWpGdFSRrQj5
 sxbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610063; x=1798214863;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=VKp74KUHrpwEBrB1T5bQFhM4a6lZ9+GUK6ZC/7/YSMo=;
 b=yh+Ptsv1fMGyl+2h9N8OsCCYuV45rzz8i5IM+GrqpDE/EYgIVXFenB+cfiJZqT1cD2
 k67m+bduYcboWhIwsKqkMqBDiz/2hPFs62Jq6OrKsAQheumXR9LiHlzu1Y8rkLauXz8r
 vZu02gcUyCri52lDKxG9fepfLqWm2FCdgPl0i7qsdLWqOZ3J13L/XLe93mTwR+brtkeb
 d3TIrC6OZ/+Uu65cfkii4bnt27X4bdiyVL5KwXxb+cfrYXAf36dM7CuS6LEpP4+9jB7H
 5Fm0HkZEKvwHlIMO+Cig6tB9+rS1JjpP1ewvoOllO2L894KFhWbX+0ornvrWUYul4pcA
 5g8Q==
X-Gm-Message-State: AB4q+uHmyduGk+ygY6LYuiOefKil8gDpD5nJ/Cf1MKDDtPhjXoQN26Y9
 sRNWHkRkYlIn5PbIomEiP7yGXOq/4U8AkL/9tMEMlOCMtmyf80PBWory0tSXx0VwUokK/kexPay
 E5W1+BTg=
X-Gm-Gg: AZFdTZfA0CA4z9gmiY9+lROT/gI+W8qIJJYWJxocxa1A9W4t/llwaROw97BDzCdO9GZ
 4lmf2Bmm6bbZ7b0wUrBovlcFMeAps8zfTb2AvkkFLUGQv5vJdSBKPbNmL3Cfnf3jIT9wvLVNhPa
 +X7JaPx2d5oEN3QRX30EjKHY6CBF2ZUqm0vUgbhk5972tBEm50ZhPsQob18TLIHp94ELSz0XrDe
 EBiyaA46oU+4P7yK3K8ShdePvM2LZcY5D8S1PdSYkEymRxwmnUgDOb7oyQet2nKYqg9gT9iGhiB
 oToPmpJ8chwEMbDbCePLfdNF9GZTWdNDfO9qcx+oUAJsH+B+z1BmCrMfWKFC6F+yZSxZKoSsRDd
 Lv453DUaojBNjH2np6RrlUxykfzmaT1LqyCx35s/UQOg1OtnnwWqV0i/gDJo447Loj5RhBSisaL
 ewI9HArWRBTWGc6tw5lUNPpyCs6z2aGeMQobdgkZWR2NhAIqvuW3rKOdymJvtub8z8ITFkYi07H
 D4Sl1bvsyPEimOYMPdGWxzqNtIN09IU2Y3rdgrpRVj84ILy7sboequGlZafcn3hC6Uv6rX4pz9g
 QA3FL8BN/+OOEn2KWDXUdzRhgYswFgXILCdX0WozMa8kSZWtjvCOotclPBsoDg/nnoe7snpPUgq
 KcMTWhzyrQjTWMUr1WymELhy3dAPjamuzhxw0aqkkdl81J25HNc7ARUeP
X-Received: by 2002:a05:600c:6285:b0:4a1:992f:d0e7 with SMTP id
 5b1f17b1804b1-4bd9e0bf789mr96652425e9.16.1797610063474; 
 Fri, 18 Dec 2026 08:07:43 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.42
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:42 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 06/42] tests/functional: Allow Asset() to work with non-HTTP
 URLs
Date: Fri, 18 Dec 2026 16:07:00 +0000
Message-ID: <20261218160736.656188-7-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x331.google.com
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

The Asset() implementation only works with HTTP URLs because it
assumes that the object it gets back from urllib.request.urlopen()
has a getheader() method.  This is only true for the HTTPResponse
object that HTTP URLs produce, not for the urllib.request.addinfourl
object that file, data and FTP URLs produce.

File URLs are obviously not useful for public QEMU tests, but they
can be helpful for iterating locally on the asset to be used by a
test before putting the final asset image up somewhere public.

Get the Content-Length header with resp.headers.get(), which works on
both object types, and matches how the urllib documentation suggests
getting headers.

Fixes: 7524e1b33679dc13 ("tests/functional/asset: Verify downloaded size")
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Thomas Huth <thuth@redhat.com>
Message-id: 20261109161443.724122-1-peter.maydell@linaro.org
---
 tests/functional/qemu_test/asset.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/functional/qemu_test/asset.py b/tests/functional/qemu_test/asset.py
index aa071ea1960..7ecfe7310b9 100644
--- a/tests/functional/qemu_test/asset.py
+++ b/tests/functional/qemu_test/asset.py
@@ -164,7 +164,7 @@ def copyfileprog(prg, src, dst):
                         }
                     )
                     with urllib.request.urlopen(req) as resp:
-                        length_hdr = resp.getheader("Content-Length")
+                        length_hdr = resp.headers.get("Content-Length")
                         verbose = os.environ.get("QEMU_TEST_VERBOSE", False)
                         if tqdm is not None and verbose:
                             args = {
-- 
2.43.0


