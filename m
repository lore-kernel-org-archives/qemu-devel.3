Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDE2606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aSl0sWx/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdpMQ-0000it-57; Wed, 16 Dec 2026 08:48:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xdpLf-0000SX-2S
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:47:16 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xdpLd-0000pI-7w
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:47:14 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso12738235e9.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 05:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797428831; x=1798033631; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oWwg7YGnDFST/y0cES1Maihfz1J9JqZifoXZBQVUclM=;
 b=aSl0sWx/6ojSmZvc6InWN5bEFexvzVzZANQ9m4NEuhSZ/2m6qYIbeoX0vNIcRXOZfL
 6lLIdyQrp5OJyNpfh+L+knSe/eQNwo/bbpreC61c9Shti6k5d/cuHQF64LduwLEnm8o6
 2lCOvjfVodgaGb07pN/d1eY8fe/j10gCEA4bXsM459wTgnBdhoHFpX/JDlY060TFvznX
 rYA5IJQgFzXeeGh2tDIsrpc0OEtxl1hT8hKByJB+fNyGkJgI7HppgM70KgMbDJG0BcWH
 Y/Q1v2xobVWAkqXr5WDQpM104FmgfQsyrAqccrzJ0KN8QAscSgFXKjpspQF27Tzh5rnj
 Oszg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797428831; x=1798033631;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oWwg7YGnDFST/y0cES1Maihfz1J9JqZifoXZBQVUclM=;
 b=ZkfTJfChaSVuSrwrx+uxgsctynWyfXEORgwDHmvrnqwwet6r/Tb7X9Ui6OGFG9ny5N
 SsvclcLmZLQD1h8FjNOgrvE5YhRdzeZxgJHJ4hm0N98UoIcGDiLGEkV8nRKnSCRSpZyt
 H2tagNbJPArGxTonNBfu7C8/zvw3KHDZ+jI9iQh4AG2KcirIpjyLbkf5XAmvzDFXU162
 hkrCpUPFablDBQgyG/aNsmX6K9m5C4Tn1osohqu0NSEK7NEY9GnmJgaCjR0T83DCqgdt
 6vkAhQiVVk7/PaSxO+zdGkAbMSKpTUW6tajSAbNoiPAKmzahYqoQoZSGl0logHm11hYP
 QNCw==
X-Gm-Message-State: AB4q+uGNakNqLI6tooaoEuYomQRyAKotpIeflhfu/CorxBj1u+Be5wd0
 gMWKZRfhVkxn6SS2NOsWD48IKFr8KIw2ls6kRThVnYhLlWNTmNxJfxAIg1JbSXfKVT0=
X-Gm-Gg: AZFdTZflvbWZUQE1rTk4UCcWUrePSHRYEDH4SpgUdaMpX2ZY8ULjwMnB8lOReE42PlT
 QpV5KsMF/bDSmSt4v2IlYaXzxUeI+L5vqe8qwArBqpr+7ed7uHPWcnMKZeDzEskw1XrZe2kTeJv
 k7Kfwc29elDyPBDa7X/evD67+HNkdnPfJfaIGxr2pEaR12n2BS/wIsbEDUPezf0adMJj1zXNglp
 xWOVgbLQO545dyqwktCvO4Zp3Y/vX/eQ4E5sM0sGptLlhF+tcFmMclvO5HT6SNdDAPXuoIJakwL
 0EG9O0IvMZanEorrDQnTj8kmu5UwtBlCzqRdUw+w59YUsIp48agB0OJ9utkpJJswfMoJGyQh3+q
 tgM6eouc2IUn9YnjrxprDrkig9nSSgoQu474ZstFpmFNGy0YRS5SajORNkHykEPlvIyiS1aQ0mK
 jZ6+geOjHApqH6RHni5NqhI82JaEDqNRL/wZQs3kt0Lse114+LkgOqiRsEXeIcuhqTYxzUTr4vk
 BlyZ0sGAhhojFqdluI6DL9uVKEc02kYSjJg9guSyHQJuGqKeHCg75G+SSE2ffu8U/oBc6+32fEA
 qxRf5rV8DrotA+nMAK1FfiYQbRZovA6gvEFBJELmBQSIbVuiIGXXLg==
X-Received: by 2002:a05:600c:524a:b0:4bd:828c:2304 with SMTP id
 5b1f17b1804b1-4bd92c72b39mr53103855e9.1.1797428831528; 
 Wed, 16 Dec 2026 05:47:11 -0800 (PST)
Received: from [127.0.1.1] ([2a10:d582:31e:0:a887:2811:1ec:97fa])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfc1e6csm106553005e9.6.2026.12.16.05.47.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:47:11 -0800 (PST)
From: Jim MacArthur <jim.macarthur@linaro.org>
Date: Wed, 16 Dec 2026 13:46:58 +0000
Subject: [PATCH v2 5/5] hw/pci: Add some more comments in pcie.c
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-jmac-pcie-rme-extensions-v2-5-1e16da9033a4@linaro.org>
References: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
In-Reply-To: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jonathan Cameron <jic23@kernel.org>, Junjie Cao <junjie.cao@linux.dev>, 
 Anisa Su <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, 
 Jim MacArthur <jim.macarthur@linaro.org>
X-Mailer: b4 0.17-dev-6be7c
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wm1-x333.google.com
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

I added these comments while working to try and make the distinction between
PCI and PCIe capability spaces more clear, and thought they might be useful.

Signed-off-by: Jim MacArthur <jim.macarthur@linaro.org>
---
 hw/pci/pcie.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/hw/pci/pcie.c b/hw/pci/pcie.c
index e7efa15788..83ac565139 100644
--- a/hw/pci/pcie.c
+++ b/hw/pci/pcie.c
@@ -1035,12 +1035,16 @@ bool pcie_cap_is_arifwd_enabled(const PCIDevice *dev)
  * uint16_t ext_cap_size
  */
 
-/* Passing a cap_id value > 0xffff will return 0 and put end of list in prev */
+/*
+ * Looks through the capability list and finds one matching the cap_id.
+ * Passing a cap_id value > 0xffff will return 0 and put end of list in prev
+ */
 static uint16_t pcie_find_capability_list(PCIDevice *dev, uint32_t cap_id,
                                           uint16_t *prev_p)
 {
     uint16_t prev = 0;
     uint16_t next;
+    /* Find the first extended capability header, after the PCI config space */
     uint32_t header = pci_get_long(dev->config + PCI_CONFIG_SPACE_SIZE);
 
     if (!header) {
@@ -1048,6 +1052,8 @@ static uint16_t pcie_find_capability_list(PCIDevice *dev, uint32_t cap_id,
         next = 0;
         goto out;
     }
+
+    /* Iterate through the PCIe config space, using the next cap offset */
     for (next = PCI_CONFIG_SPACE_SIZE; next;
          prev = next, next = PCI_EXT_CAP_NEXT(header)) {
 
@@ -1067,11 +1073,19 @@ out:
     return next;
 }
 
+/*
+ * As above, but ignoring the 'prev' parameter.
+ * Returns offset of that capability in the config space.
+ */
 uint16_t pcie_find_capability(PCIDevice *dev, uint16_t cap_id)
 {
     return pcie_find_capability_list(dev, cap_id, NULL);
 }
 
+/*
+ * Given a capability at position pos, set that's capability's
+ * next capability offset to 'next'.
+ */
 static void pcie_ext_cap_set_next(PCIDevice *dev, uint16_t pos, uint16_t next)
 {
     uint32_t header = pci_get_long(dev->config + pos);
@@ -1101,6 +1115,7 @@ static void pcie_ext_cap_set_next(PCIDevice *dev, uint16_t pos, uint16_t next)
 bool pcie_insert_capability(PCIDevice *dev, uint16_t cap_id, uint8_t cap_ver,
                             uint16_t offset, uint16_t size)
 {
+    /* Start at the PCI Extended configuration space */
     uint16_t pos = PCI_CONFIG_SPACE_SIZE, prev = 0;
     uint32_t header;
 

-- 
2.43.0


