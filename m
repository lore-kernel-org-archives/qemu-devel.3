Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CC7606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4RZnAit
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKJG-0007pg-AP; Thu, 17 Dec 2026 17:50:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xeIh3-0000dd-8h
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:07:27 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xeIgt-0006wP-82
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:07:14 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DB28040402;
 Thu, 17 Dec 2026 21:06:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 321A71F000D9;
 Thu, 17 Dec 2026 21:06:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797541617;
 bh=r2eKUsbUP1knKS5NpcjPRvuvXeyRoZ6EuW9iFK7PE+8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=F4RZnAiteIsDQwF9Cu89KChRtjuC2es4mbowhtk4tHAsjotJXvVQuXqSKkBRQNVJx
 a42wOB1lwSyTLLfJ7tFC2kNUo9FxDjMNmZ0ay0CrmsYCxrhVVxKL1kmH4NeUEmKRUa
 yNVOwAbu06Edrf00exIEDB0rGFw8031vlczReIyInc6K0qJldasQNNCkDrAY4Yh8CO
 jrcenvmjJyd8zqLRFeLLCeEYl9iotnq0SpbrWDokWnSFzyfLhHFS2hOjxPiWHDb8zu
 Xk2exZTZKbd40nP1NLeWoVM0G1XnKbDBZ4uL2RjBPEeQkKU8Mfbd5vIO+e6CM82SCT
 x61tJyZq+KYaQ==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Keith Monahan <keith@techtravels.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>, Helge Deller <deller@gmx.de>,
 Richard Henderson <richard.henderson@linaro.org>,
 Mr Lalley <mr_lalley@yahoo.com>
Subject: [PULL 3/7] hw/hppa: Emulate SEAGATE ST12400N hard disc drive on 715
Date: Thu, 17 Dec 2026 22:06:44 +0100
Message-ID: <20261217210648.5270-4-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217210648.5270-1-deller@kernel.org>
References: <20261217210648.5270-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c0a:e001:78e:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=sea.source.kernel.org
X-Spam_score_int: -53
X-Spam_score: -5.4
X-Spam_bar: -----
X-Spam_report: (-5.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

HP-UX 9.05 (and HP-UX 9.03 with patch PHSS_5776) is quite picky and installs on
drives listed in /etc/disktab only.  One such supported drive is the Seagate
ST12400N (Hawk 2, 2,15 GB SCSI-2) which has 4.194.685 sectors (with 512 byte
each) and this disktab entry:

SEAGATE_ST12400N|ST12400N|Seagate Hawk 2 2.15GB:\
	:ty=winchester:ns#84:nt#19:nc#2621:\
	:s0#2097342:b0#8192:f0#1024:\
	:se#512:rm#5411:

Change the default values in qemu for the 715 machine to emulate that
disc and while at it, change the CD-ROM model as well.
That way it is possible to install HP-UX 9 out of the box without the
need to provide special options on the comand line.

Note that HP-UX 10.x with LVM does not use /etc/disktab, so for it any
disc model can be used.

Signed-off-by: Helge Deller <deller@gmx.de>
---
 hw/hppa/machine.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/hw/hppa/machine.c b/hw/hppa/machine.c
index b4c2435af2..776665f85a 100644
--- a/hw/hppa/machine.c
+++ b/hw/hppa/machine.c
@@ -1086,6 +1086,12 @@ static void HP_A400_machine_init_class_init(ObjectClass *oc, const void *data)
  */
 static GlobalProperty hp_715_scsi_quirks[] = {
     { "scsi-hd", "quirk_mode_page_no_flexible_disk", "on" },
+    { "scsi-hd", "vendor", "SEAGATE" },
+    { "scsi-hd", "product", "ST12400N" }, /* at least 4194685 sectors */
+    { "scsi-hd", "ver", "8720" },
+    { "scsi-cd", "vendor", "TOSHIBA" },
+    { "scsi-cd", "product", "CD-ROM XM-5401TA" },
+    { "scsi-cd", "ver", "1036" },
 };
 
 static void HP_715_machine_init_class_init(ObjectClass *oc, const void *data)
-- 
2.54.0


