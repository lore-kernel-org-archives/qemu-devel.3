Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1B8606A687
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AnFp1WDK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdpMI-0000cJ-It; Wed, 16 Dec 2026 08:47:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xdpLe-0000SL-DK
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:47:15 -0500
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xdpLc-0000bn-Ra
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:47:14 -0500
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so17611795e9.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 05:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797428830; x=1798033630; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=grJCQ0pH4OyuchK++XesAGvlyUc+ueFKmC/NYOh/KVw=;
 b=AnFp1WDK1Xa4+PyFECMj1r6gy0427Gu13tHgEh4KbpBTHNaUWMNMtWecCpUrSSkV/3
 l0w7WFDCOiV1gRnjmVNgmmuczefvUw4bLypV2Hfg2tKjRuybnhMxcwd1dSt9/r3rwIMT
 p1xRUGCTUexVgRvrABvh9GI7uMS3khgQuv0mCffSk5iJZTMyBd86PkMFSrbfOm9HJbgp
 hU8MJGfC+MzpAww6+W8J1BMslUKEkzuvcY+d+QLvcuLsrPOROmhm0TG03+hYlDQKPVZ5
 /2mTvUTt/gThhtpyX5St8lXUNJNe4y9hqQFEMw7X6wobauL1ts+yFYYAlLlCdrIrrktt
 B9Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797428830; x=1798033630;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=grJCQ0pH4OyuchK++XesAGvlyUc+ueFKmC/NYOh/KVw=;
 b=Jjzfa7sMz+Tls/kWhQumwFmRWwqhRGsTuad7fP3Hh1iUZX8VMYqHXdF7rhXnVmTpGA
 R4o2ivxXvO9Jy+3sgyLv/KV97V0oiFPUel1TtgukEre4brIbYewSo9Gq2zCRC9XUu2iV
 qEWUR/QFqJMI0blznVP1qXo5qp3SK1zpdwzPrXpcQwM+foHkt5RamH2O6S4VdqWLnDkX
 tUYN8bsEvUyMDSI9Y8z3q6JmmfjIv/cwYsKv8jvN0WhidaDXdTYxXdd8T/SQKsazT3sm
 yYURGKqHTgD9yhPITV5BJRCvrJilxzADJRmubnK3eh5EyhBJben/jGfOiiHRRJuefMUM
 rpzw==
X-Gm-Message-State: AB4q+uH/68sube8zaOia9sIjnLLq9PJeNjObubIUNnnoi23C1oqGT2Zw
 W1WbjnDTm0y5lxth5HNmmdwGks+R46+H0tSI0uLZGo7PcO0tlpKp4L06LQcUamt3INo=
X-Gm-Gg: AZFdTZfI4aXAlU7wPMjt0KmX+nxZS1wxFMn/+FA7w3YvS0NdEtLutl1CJL42cUJzjzo
 QlRTu1h5tPHq6+p5NmHJ7JTJ9Hb+/iU2KBAhJ/lbsmwJWn5IeyaDYZmT5/PNiNxjhfra/UdZoe4
 DkUxkhwRsHCRPpvogQt06MqC3vGZ9GkRjzzCiKhjSAETblmWXO6TyBkbk65Q1diWpMp+6CniyVb
 9PZjiR0460ga2V3QSUVS8ChIo1eSUSADGLjTHXWAfGuAX6sZT1309RPhQnH794wtQPUTXAWjZe3
 Dhw8TlMa3zvZoJAzkNo5C80W6pCjDDaAJH8x1TCFS8/JvjZAJ1XDoZ1EN5TUHxdiEYdnpHik7Si
 glvWuz7LO+8FZAfYUTiuQ8wFqAiyG6vJYlLT96lXlo5L+ge+WIn583wcYdgSk6UIcex0159wiyL
 /8H6cFjU1dixSVSRaUezC7cB/Arz/xporTnH4iUJdbxbR8UAWk/mvSGiM2EaDJzXQnK0mivae46
 uSn/FV0UhKQq8zA2+ZHyoP4F1ey/GGYYfMi15B6KgpixySbS3+8wTFysNteSHfo14ATnxOWAClI
 9ba0nm8Zr/mKxyJDLX753ESIJ4pabAF34XG3pFwitVbLYVeBWEaUlg==
X-Received: by 2002:a05:600c:19c6:b0:4bb:741d:ea0 with SMTP id
 5b1f17b1804b1-4bd936b8a43mr47221435e9.17.1797428830157; 
 Wed, 16 Dec 2026 05:47:10 -0800 (PST)
Received: from [127.0.1.1] ([2a10:d582:31e:0:a887:2811:1ec:97fa])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfc1e6csm106553005e9.6.2026.12.16.05.47.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:47:09 -0800 (PST)
From: Jim MacArthur <jim.macarthur@linaro.org>
Date: Wed, 16 Dec 2026 13:46:56 +0000
Subject: [PATCH v2 3/5] hw/cxl: Use pcie_add_dvsec_capability
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-jmac-pcie-rme-extensions-v2-3-1e16da9033a4@linaro.org>
References: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
In-Reply-To: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jonathan Cameron <jic23@kernel.org>, Junjie Cao <junjie.cao@linux.dev>, 
 Anisa Su <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, 
 Jim MacArthur <jim.macarthur@linaro.org>
X-Mailer: b4 0.17-dev-6be7c
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wm1-x32e.google.com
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

Since we added pcie_add_dvsec_capability, use it to simplify
cxl_component_create_dvsec.

Signed-off-by: Jim MacArthur <jim.macarthur@linaro.org>
---
 hw/cxl/cxl-component-utils.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/hw/cxl/cxl-component-utils.c b/hw/cxl/cxl-component-utils.c
index a624357978..a3da5d3191 100644
--- a/hw/cxl/cxl-component-utils.c
+++ b/hw/cxl/cxl-component-utils.c
@@ -492,10 +492,7 @@ void cxl_component_create_dvsec(CXLComponentState *cxl,
     assert((rev & ~0xf) == 0);
 
     /* Create the DVSEC in the MCFG space */
-    pcie_add_capability(pdev, PCI_EXT_CAP_ID_DVSEC, 1, offset, length);
-    pci_set_long(pdev->config + offset + PCIE_DVSEC_HEADER1_OFFSET,
-                 (length << 20) | (rev << 16) | CXL_VENDOR_ID);
-    pci_set_word(pdev->config + offset + PCIE_DVSEC_ID_OFFSET, type);
+    pcie_add_dvsec_capability(pdev, offset, length, CXL_VENDOR_ID, rev, type);
     memcpy(pdev->config + offset + sizeof(DVSECHeader),
            body + sizeof(DVSECHeader),
            length - sizeof(DVSECHeader));

-- 
2.43.0


