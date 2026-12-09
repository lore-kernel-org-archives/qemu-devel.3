Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E64D606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vGaZ0NJX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbO6q-0006Lj-4o; Wed, 09 Dec 2026 15:17:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO69-0005RI-VS
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:17:11 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO65-0001nG-W2
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:17:08 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f0213202fdso8951785ad.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847423; x=1797452223; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5441FuHsTE4+VNAAN9IpQ+nxMvPG4b0Qt/NjzEEnxOI=;
 b=vGaZ0NJXdL7zo1S4GQzVPCVSvO6z039N7e/A5Ke49v+cwL4y/39ZzVjA8J9gZw08B+
 SLKUyBvuW3yW96KqxLuQJHg6aTuuALUaKA9Cmw8qXvaHFWLbavmvyHhJEUwquswvM5JQ
 AiOFKruR2ABvwXgT+RCKns5HYzLDEb8e+5c5Mztc8iOHXZoaVtNoJeD+VB3SEJwp9HZx
 HwHU3VrhlvWmpXyIyGLGtUKzQJ9uBj4pwIzifAek9NFbgzVnVhx1UcMJxcp4q7s2EBu6
 dngn//tErArRPkN3/zGXRfZrSfVt4ZYFdFdTfSWfoppXKNFiWjWSNkhE5N704HORs4SZ
 xoVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847423; x=1797452223;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5441FuHsTE4+VNAAN9IpQ+nxMvPG4b0Qt/NjzEEnxOI=;
 b=aLsQ2Rm1fYmht2AAvvWNYBi7X5gwrLS+Sm+UbWPvWqFu/hNT9IJHRh5EE490s5Y7Jf
 xgcVi/1Gg9qc86PjXJs0e+ToE8Sceg836o5AUU8qavMGZ21ZP2EzTSfgPbeRVxeCJvxv
 Jm6hhIQIPV1isxNJmVmRYAaX+CrHdvppjv1fwZ4fQZHXF9b2/HQni2HzzsjUe2kb4YZ9
 6zYPuAhLd3HmRG12trsPmFqgg5s99bcUU9U+u7XxzWi+4VpVhOt8/psLp1BoDgGHdFz9
 TYqeyCsL3vNCAGRSJvs3UKWrKgWrBlOwwdwW9+H5+fV6/oopDvPLfsZwD/Bg7XgjxTXK
 Iwfg==
X-Gm-Message-State: AB4q+uHi/p2reBEkPIpOA8uylq00v6Cgf4TG0inWj7zWGqVJIZ0UJCMS
 4aWuN/t348gnPQ+47DDqqfDF6nJtlTAQsIfdBJdxEuE/iS4vjQZk0seWbG8D3fAcZVE=
X-Gm-Gg: AZFdTZeE+mbxohyoIvSGuMDkYM5b7nZnMF7bnJyoDPo5c3evXw2CFkRl4LiM4Z7E9/L
 ayJzE43CgeeDIp4U7QuI5bcs1/jRoFWPjBclpO+cdCkyNR7uwBJy3xnTJ3PleA6iJAA0yE/ltxa
 zzsTQY8Y8K8h58WoSHbhwxpxNaCFWcpabRHOwg548f/8UKIafc8YVxuArzFRy9jwetFVJFu1wYV
 lsjXfENDuyHlUvmH/RWRyTRNJYLhHSABxm3JKIioGc1Rf7jzehG2Y1AGi0n+JJCYL3VROoAoaEV
 +3dS4PY9cigXMHMD5oD8y6bNQQw2/DaW+x+4uiBfISAHV/xz3rneAO75gBSQrE1xySvEbYePf/W
 FD79WcZf5rl04kgCaAtz1cYnxGREYNzXMCEOMDUZysFH36bglFrqqSGaPII15wERCUlOpiGIcL0
 6xtHj9Gr+SabScxMR+33AxBvmRF+FekrzPxzSNoaUfLbornM3NvwHifMRAoGYl2/zSuImTvCus7
 utXNS3WIEz2YktZPRwft+gm4w1gUUsyvVVYj70ld/nwez5+swdlr5UnrilDh9c9jJAnr55u3/vw
 Sjm1xFATa+prFSxy3Ez5IniMwKuzIzQexRLb7C87zDkpiUGSfAF09pk=
X-Received: by 2002:a17:902:ccd2:b0:2df:35f1:8771 with SMTP id
 d9443c01a7336-2f42c572e5emr36219665ad.54.1796847423428; 
 Wed, 09 Dec 2026 12:17:03 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.17.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:17:03 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 23/24] hw/arm/boot: Load DTB as is for confidential VMs
Date: Wed,  9 Dec 2026 14:16:26 -0600
Message-ID: <20261209201627.358877-24-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x62c.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

Load DTB without modifications when provided.  That way it is possible
for a verification entity to reconstruct the Realm's initial measurement.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/boot.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/hw/arm/boot.c b/hw/arm/boot.c
index 1e8efada209f..9b3d3558bcbc 100644
--- a/hw/arm/boot.c
+++ b/hw/arm/boot.c
@@ -477,7 +477,14 @@ int arm_load_dtb(hwaddr addr, const struct arm_boot_info *binfo,
     g_autoptr(MemoryDeviceInfoList) md_list = NULL;
     Error *err = NULL;
 
-    if (binfo->dtb_filename) {
+    if (binfo->dtb_filename && binfo->confidential) {
+        /*
+         * If the user is providing a DTB for a confidential VM, it is already
+         * tailored to this configuration and measured. Load it as is, without
+         * any modification.
+         */
+        return rom_add_file_fixed_as(binfo->dtb_filename, addr, -1, as);
+    } else if (binfo->dtb_filename) {
         char *filename;
         filename = qemu_find_file(QEMU_FILE_TYPE_DTB, binfo->dtb_filename);
         if (!filename) {
-- 
2.53.0


