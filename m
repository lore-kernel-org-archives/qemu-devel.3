Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94014606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=bMHd/5Tt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfe5M-0001lM-Vc; Mon, 21 Dec 2026 09:10:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfe2u-00017k-S8
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:07:34 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfe2r-0003we-T8
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:07:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797862036; bh=8CeYq18XrSs0hNeL3my8J4aDmCvkslSFwoaIP94Fqak=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=bMHd/5Ttr1ExlN+FC0AgN9yjoWCOk4Rb40nvTdH1sXE+O9xeKBsP7vchkLR4m4M0a
 v8djAkBNjKDCquPB3G8L2/d9yzaFbQgjKopfffVs1Dr/0CPWUCpCJRAxnZ89a62+4L
 zMAtR96xacCy8/jlxGIPN9XGovLvG3uqXdAQw6BY=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 21 Dec 2026 15:07:16 +0100 (CET)
X-EA-Auth: 5rd0hEO5mnpAqrCoMGd1ezkJngrhLwN/9Q1NFYUvNlBbDjWXbgechNKXf+mytiWsZfAlL7EDPFC9pLbW2sS1H8wDQ12hUEVX
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Fam Zheng <fam@euphon.net>,
 Fabiano Rosas <farosas@suse.de>, Darren Kenny <darren.kenny@oracle.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Alexander Bulekov <alxndr@bu.edu>,
 Stefan Hajnoczi <stefanha@redhat.com>, Craig Lalley <mr_lalley@yahoo.com>,
 Jens von Bulow <jens@tnt.co.za>, Helge Deller <deller@gmx.de>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
Subject: [PATCH v2 7/7] tests/qtest/lsi53c895a: Test SFBR,
 STIME1 and ISTAT0.SRST
Date: Mon, 21 Dec 2026 15:06:38 +0100
Message-ID: <20261221140639.16586-8-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221140639.16586-1-philmd@mailo.com>
References: <20261221140639.16586-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.11; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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

From: Craig Lalley <mr_lalley@yahoo.com>

Check SFBR readback, STIME1 readback, expiry and cancellation,
and that ISTAT0.SRST resets the operating registers but keeps
DCNTL.COM and the PCI configuration.

Reported-by: Jens von Bulow <jens@tnt.co.za>
Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
Signed-off-by: Helge Deller <deller@gmx.de>
[PMD: Split patch, reworded description]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@mailo.com>
---
 tests/qtest/fuzz-lsi53c895a-test.c | 66 ++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/tests/qtest/fuzz-lsi53c895a-test.c b/tests/qtest/fuzz-lsi53c895a-test.c
index da44bf7e2be8..a1199cc6fa3a 100644
--- a/tests/qtest/fuzz-lsi53c895a-test.c
+++ b/tests/qtest/fuzz-lsi53c895a-test.c
@@ -148,6 +148,69 @@ static void lsi_write_dsp(QTestState *s, uint64_t mmio, uint32_t dsp)
     qtest_writeb(s, mmio + 0x2f, (dsp >> 24) & 0xff);
 }
 
+/*
+ * Verify register 0x08 (SFBR) readback, STIME1 general-purpose timer
+ * readback/expiry/cancel (80 MHz 100 us base), and ISTAT0.SRST resetting
+ * operating registers while preserving DCNTL.COM and PCI configuration
+ * space.
+ */
+static void test_lsi_reg_srst_sfbr_stime1(void)
+{
+    QTestState *s;
+    const uint64_t mmio = 0xff100000;
+
+    s = qtest_init("-M q35 -m 64M -nodefaults "
+                   "-device lsi53c895a,addr=0x1");
+
+    qtest_outl(s, 0xcf8, 0x80000814); /* PCI BAR1 (MMIO) */
+    qtest_outl(s, 0xcfc, mmio);
+    qtest_outl(s, 0xcf8, 0x80000804); /* PCI Command Register */
+    qtest_outw(s, 0xcfc, 0x0007);     /* Enable I/O, Memory, Bus Master */
+
+    /* SFBR (0x08) reads back written value rather than 0x00 */
+    qtest_writeb(s, mmio + 0x08, 0x5a);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x08), ==, 0x5a);
+
+    /*
+     * STIME1 (0x49) stores value and fires SIST1.GEN after the 80 MHz
+     * period elapses: GENSF | GEN=4 -> 800 us * 16 = 12.8 ms (discriminates
+     * from 16.0 ms under the older 40 MHz 125 us base).
+     */
+    qtest_writeb(s, mmio + 0x49, 0x24);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x49), ==, 0x24);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x43) & 0x02, ==, 0x00);
+    qtest_clock_step(s, 10000000); /* 10 ms: must not have expired yet */
+    g_assert_cmphex(qtest_readb(s, mmio + 0x43) & 0x02, ==, 0x00);
+    qtest_clock_step(s, 4000000);  /* 14 ms total (< 16 ms): expired */
+    g_assert_cmphex(qtest_readb(s, mmio + 0x43) & 0x02, ==, 0x02);
+
+    /* Clearing STIME1 disarms timer and reads back 0x00 */
+    qtest_writeb(s, mmio + 0x49, 0x00);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x49), ==, 0x00);
+
+    /* ISTAT0.SRST resets operating registers, keeps DCNTL.COM and PCI BARs */
+    qtest_writeb(s, mmio + 0x38, 0x12); /* DMODE */
+    qtest_writeb(s, mmio + 0x3b, 0x11); /* DCNTL: SSM | COM */
+    qtest_writeb(s, mmio + 0x49, 0x25); /* STIME1: GENSF | GEN=5 -> 25.6 ms */
+    qtest_writeb(s, mmio + 0x14, 0x40); /* ISTAT0.SRST */
+
+    qtest_outl(s, 0xcf8, 0x80000814);
+    g_assert_cmphex(qtest_inl(s, 0xcfc), ==, mmio);
+    qtest_outl(s, 0xcf8, 0x80000804);
+    g_assert_cmphex(qtest_inw(s, 0xcfc) & 0x0007, ==, 0x0007);
+
+    g_assert_cmphex(qtest_readb(s, mmio + 0x14), ==, 0x00);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x38), ==, 0x00);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x3b), ==, 0x01);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x49), ==, 0x00);
+
+    /* SRST stopped gp_timer, so advancing virtual time must not raise GEN */
+    qtest_clock_step(s, 60000000);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x43) & 0x02, ==, 0x00);
+
+    qtest_quit(s);
+}
+
 /*
  * Verify that Select stops SCRIPTS immediately while SIST1.STO is already
  * latched (with SIEN1.STO masked), and that SCRIPTS resumes normally once
@@ -221,6 +284,9 @@ int main(int argc, char **argv)
     qtest_add_func("fuzz/lsi53c895a/lsi_dma_reentrancy",
                    test_lsi_dma_reentrancy);
 
+    qtest_add_func("fuzz/lsi53c895a/reg_srst_sfbr_stime1",
+                   test_lsi_reg_srst_sfbr_stime1);
+
     qtest_add_func("fuzz/lsi53c895a/select_latched_sto",
                    test_lsi_select_latched_sto);
 
-- 
2.55.0




