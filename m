Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB36606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kq2U6SC9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U5/2my3s
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xboBy-00006X-Lp; Thu, 10 Dec 2026 19:08:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xboBw-0008UA-4z
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:08:52 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xboBu-0005t1-FN
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:08:51 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAIAZRO1715497
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:08:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 rOuyKpU/qpxglfVl4CvEt6Vvpny769n3fuMp0AvJcj4=; b=Kq2U6SC9DX0vT3x1
 nw0RERLwrCbsy9n9wkQXWx3yt4szbWdozrR6SpANTC1ss24xyIeBRh+R58O7YkLO
 W+4K7XPIKQgUv1jebrrLO+M2EICxA8g1RxzN1Ft5ko1Re8qBVmnQ5P/+r8H9numD
 YS6gTxrKTX05aC5axyCJe9gwuYUvTIlR9dwpBIR8ofX+noQ8KFpBILOOTQGISap9
 MXaO5Wp8gWIUU6mx4ggSNcnMyCMbPK8PhIRmi9DIeCm6tLhJsHbGKBuUNjXvsDtu
 rwSCGdgZPK8uUMNe2XHGI6TOBXT05SLcsWx9rDBbl0Z5q239M3XsNh3tnu4uZdfh
 NM0Lqw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcdatws-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:08:49 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55c950b47ffso1105571cf.2
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796947729; x=1797552529; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rOuyKpU/qpxglfVl4CvEt6Vvpny769n3fuMp0AvJcj4=;
 b=U5/2my3s3YNDr9nI1Leyd4QFzO0qX9R/5rrTQ+d8KrpM3Vv23/r0StG0GSgPUSVSH0
 ujpWn2vso0P6X024PEzVdVPW2CwoKs9mu1a0bNJy2FkWtUeAyVw5CFYiJV9b3pwgRr9/
 JjOYWfm8FzshgPvwTAYn/ZIS+XytmqcC3Pz8oCyJTEJPqCF8zdDAQ/Fx/b38cqiDikWK
 kx4D56P+Zc0FKJ4/P4YLmEIoTEvSzCp/7BBH4ZNxlE1EtMyakrsGZ0BxfBYqfG3XqJK7
 tjdVv/90pJVu6kK2ZUDmYfM2pPfWNpdEufEiQgDzlvDJjFZK/ZGQYWcyYrZAOpgLPZnX
 38WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947729; x=1797552529;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rOuyKpU/qpxglfVl4CvEt6Vvpny769n3fuMp0AvJcj4=;
 b=hfszClzyNWocX3V8gqqFWSAINTroZN/h/ycl4s09pCtrfTvyZzNPr5jvOt03QUtmBc
 fbdymCppBM44QdBef2/YaYwbQEdMeeC+emurbkBu+u2ZoZMicZ1MxHXW0OtwiDV7X55z
 xY3wkDY5cBnPZIIxubhVC5garWX3hQOM31YFoCjDLDlJ1LtlpXSMlMpLjANP/6QHdUTt
 Mwvd8QMmQhOBuaHuQOz7riqzMDx1q0edM4D8skrKqRs7MEYa86HMC8JQ94/POgjSdbj7
 JrfsdpY3Lt6uYZAB0GH84GdlDdd3vvX92K2UgqRjsQPyLhwSdP3iUnRu50ue+Cu+6lAy
 OzXQ==
X-Gm-Message-State: APuU4Z8X4mig9dCYsevp67A09zQteQIxSoi3SfHENLEH6+f2/vQi5ddo
 M+yw4wU05xjXNXw5qDKi2H7xL/DvaSlIHh3CtvJJ1s7wEmIvrYWDBXKalrbwWroGXttFlWG0eGc
 reOputad8IZWf+xeqtpzlCbQPR1loZb+RlC+7wczEdAg8WxPqipEDV/6uqAvRqP5eGOzN
X-Gm-Gg: AZFdTZeHPS1y5wZMreL1ObYAD0Z/N013Z+uEO8gc1zWSKk8jgJqY5ff0c07S1z5leuq
 z/q0lSgdLMS+hBOvh7klbICAIDtzkge1mZXOqREBGxO099BEq/6zhiqgamTXx3U2xWUyCN8qdJQ
 8GU7rlSkWN2BtUUcn0WD7oKigi+3IMzaGrpjcUD9aDHcMu8Azb9pPoAHM3odteuWR32xlrwToFD
 BUa+mRX+r1o3rM6rRoetx/PxL8pYE+GZd/2NX5qMKfqiEVVOrLAOODAcHmC5SDvd+oYLE4RFVvN
 OSjmyrBhIHf3C9fiOLNLfqsUboUfLYJFhFngVDiBc1n+22F8u4RXHR5aFZUX1YPaSnaUP9BwtxA
 +gwm5Ucnu09DS0coY/Cm9aNcOHi/UYDUow/fKo4JBVbc5/uZcETGks1HI6vmf6pZ1vmv3d9ql/y
 v+HzU0YTe3yGb/vVcI6zeJNy9H
X-Received: by 2002:ac8:5d88:0:b0:535:175c:523f with SMTP id
 d75a77b69052e-55e991ec0ccmr21530261cf.53.1796947728443; 
 Thu, 10 Dec 2026 16:08:48 -0800 (PST)
X-Received: by 2002:ac8:5d88:0:b0:535:175c:523f with SMTP id
 d75a77b69052e-55e991ec0ccmr21529881cf.53.1796947727964; 
 Thu, 10 Dec 2026 16:08:47 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28b1c383sm8840595e9.3.2026.12.10.16.08.45
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 16:08:46 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bernhard Beschow <shentey@gmail.com>,
 Sven Schnelle <svens@stackframe.org>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Thomas Huth <th.huth+qemu@posteo.eu>, Zhao Liu <zhao1.liu@intel.com>,
 John Snow <jsnow@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 2/6] tests/functional: Add VGA text screen helper
Date: Fri, 11 Dec 2026 01:08:25 +0100
Message-ID: <20261211000829.3396-3-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211000829.3396-1-philmd@oss.qualcomm.com>
References: <20261211000829.3396-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: TWBztvweH8rwwm_6X--5Mc7SxQ7GZ4xH
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1b3f11 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=0wDogCdd9A4uDJXmujEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX5AhuWS0JGAza
 3hm4ZwagQSuqRp2BCBJQld3MD9lJl66mVwvzTD0dzHRD0+s4derd8J7lpFFfRsLxiQ4AjTEvaTk
 vL8dFVFkLN+cZyxSxwN3J4OZddzESjQ=
X-Proofpoint-ORIG-GUID: TWBztvweH8rwwm_6X--5Mc7SxQ7GZ4xH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfXyNNDeOVZBM85
 FKByF8Zx55Bi1gu/Bt/M4mKy4q6DG6HyUJBZ/AtWpdBFB2wcaDa8IWj4UQP9wiX+PJqscAw6Dv5
 Xj4VEFlGB3cpOOmX4yKIaRQ2WotaYdq2GA8wkskYocliNGSUgwrwkr/8yirxhibE0T7qTQYhYLS
 Clc2+/U3FEBLxQ30f72L0o1yPEZeZzwopnS6VXx5F7MgU6Y57hDmwp9aV2iYQ3iJEt1wunONlcf
 wQ/NifZK0cHkhiBScM7fiCx4nOVFa2YD1pYDI395cX9ofFF3ozA/NKjc3UAMg8KPc2UkBBsPwLA
 ez0bqMZJKmO/cKVPtigDlGnFJyu+XjpRtVoPP9OFVShiTeI/9hEhBiVf0L4+tPTXLC+GmQaw+td
 auwO0CagzXwB6XhUEFPR2T715UjVl3EEjPjuTNrSEJDGdyNEsUFE6qAPey9duZtiTK4C+73IWTu
 XvwO0OZZg70geKlyOCw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110000
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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

Add VgaText, which reads the text buffer from guest memory,
so tests can wait for a line such as a DOS prompt.

AI-used-for: code (prototype)
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 tests/functional/qemu_test/display_vga.py | 49 +++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 tests/functional/qemu_test/display_vga.py

diff --git a/tests/functional/qemu_test/display_vga.py b/tests/functional/qemu_test/display_vga.py
new file mode 100644
index 000000000000..a1c487cd6ca6
--- /dev/null
+++ b/tests/functional/qemu_test/display_vga.py
@@ -0,0 +1,49 @@
+# VGA text mode helpers for functional tests.
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+import time
+
+
+class VgaText:
+    '''80x25 VGA text screen of a running test.'''
+
+    COLS, ROWS = 80, 25
+    COLOUR_BASE = 0xb8000      # guest physical address on a x86 PC
+
+    def __init__(self, test, base=COLOUR_BASE):
+        '''@base is the guest physical address of the text buffer.'''
+        self.test = test
+        self.base = base
+
+    def read_memory(self):
+        '''Return the text buffer: a (character, attribute) pair per cell.'''
+        path = self.test.scratch_file('vga-text.bin')
+        self.test.vm.cmd('pmemsave', val=self.base,
+                         size=self.ROWS * self.COLS * 2, filename=path)
+        with open(path, 'rb') as fobj:
+            return fobj.read()
+
+    def text_lines(self):
+        '''Return the 25 text rows, with trailing blanks removed.'''
+        chars = self.read_memory()[::2].decode('cp437')
+        # Code page 437 shows 00h and FFh (decoded as U+00A0) as blanks
+        return [chars[i:i + self.COLS].rstrip(' \0\xa0')
+                for i in range(0, len(chars), self.COLS)]
+
+    def wait_for_line(self, line, count=1, timeout=60):
+        '''
+        Wait until at least @count text rows are exactly @line.
+        Fail the test after @timeout seconds.
+        '''
+        self._wait_for(lambda: self.text_lines().count(line) >= count,
+                       f'{count} x {line!r}', timeout)
+
+    def _wait_for(self, is_done, what, timeout):
+        deadline = time.monotonic() + timeout
+        while not is_done():
+            if time.monotonic() > deadline:
+                screen = '\n'.join(self.text_lines()).rstrip()
+                self.test.fail(f'timed out waiting for {what}, '
+                               f'screen is:\n{screen}')
+            time.sleep(0.5)
-- 
2.55.0


