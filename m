Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B15A606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Ej+8rtOf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xegG0-0003VC-Gq; Fri, 18 Dec 2026 17:16:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xegFq-0003TV-47
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:16:49 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xegFn-0007nA-Ex
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:16:44 -0500
Received: from DESKTOP-TUU1E5L.localdomain (p50892ec8.dip0.t-ipconnect.de
 [80.137.46.200])
 by linux.microsoft.com (Postfix) with ESMTPSA id 777A720B7170;
 Fri, 18 Dec 2026 14:16:40 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 777A720B7170
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1797632201;
 bh=FC83ifrYryQ/GZRB8L4JZuhA320K42mUSP4rLdFlucc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=Ej+8rtOfmVHuLgJ/LMxjV28nXIMXxrmYHxXizD/IoV/A4HfMCiscatb2QENwCNWpG
 Ki/ombqhts/qO2rMXLMEPvTVTXo4RveaGdGtxKPxQNfVYx2FsN5D+zWdqvcGQkK2NC
 +krCyAbtt1HJCqMvDJ8YFHMhzw0jsWYZmQG0tSCA=
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: qemu-devel@nongnu.org
Cc: Wei Liu <wei.liu@kernel.org>,
 =?UTF-8?q?Doru=20Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>,
 Magnus Kulke <magnuskulke@microsoft.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PULL 02/12] accel/mshv: Return -errno when vCPU creation fails
Date: Fri, 18 Dec 2026 23:16:07 +0100
Message-Id: <20261218221617.266954-3-magnuskulke@linux.microsoft.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218221617.266954-1-magnuskulke@linux.microsoft.com>
References: <20261218221617.266954-1-magnuskulke@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=13.77.154.182;
 envelope-from=magnuskulke@linux.microsoft.com; helo=linux.microsoft.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Propagate the MSHV_CREATE_VP ioctl error from mshv_create_vcpu()
through mshv_init_vcpu() instead of returning -1.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Doru Blânzeanu <dblanzeanu@linux.microsoft.com>
Reviewed-by: Magnus Kulke <magnuskulke@linux.microsoft.com>
Signed-off-by: Magnus Kulke <magnuskulke@linux.microsoft.com>
---
 accel/mshv/mshv-all.c       | 2 +-
 target/i386/mshv/mshv-cpu.c | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/accel/mshv/mshv-all.c b/accel/mshv/mshv-all.c
index be056af23d..8aae36c13a 100644
--- a/accel/mshv/mshv-all.c
+++ b/accel/mshv/mshv-all.c
@@ -513,7 +513,7 @@ static int mshv_init_vcpu(CPUState *cpu)
 
     ret = mshv_create_vcpu(vm_fd, vp_index, &cpu->accel->cpufd);
     if (ret < 0) {
-        return -1;
+        return ret;
     }
 
     mshv_arch_init_vcpu(cpu);
diff --git a/target/i386/mshv/mshv-cpu.c b/target/i386/mshv/mshv-cpu.c
index c145bbc447..9f1b9a053e 100644
--- a/target/i386/mshv/mshv-cpu.c
+++ b/target/i386/mshv/mshv-cpu.c
@@ -2239,8 +2239,9 @@ int mshv_create_vcpu(int vm_fd, uint8_t vp_index, int *cpu_fd)
     };
     ret = ioctl(vm_fd, MSHV_CREATE_VP, &vp_arg);
     if (ret < 0) {
-        error_report("failed to create mshv vcpu: %s", strerror(errno));
-        return -1;
+        ret = -errno;
+        error_report("failed to create mshv vcpu: %s", strerror(-ret));
+        return ret;
     }
 
     *cpu_fd = ret;
-- 
2.34.1


